// ZIsland — free Dynamic Island tweak by taym (ZTR)
// Injects into SpringBoard only and draws a pass-through black pill at
// the top centre. Idle: small pill with camera dot. It expands with a
// springy animation for music (equalizer bars), charging and low
// battery, showing time + battery %. Plain Objective-C, no Logos, so
// it builds with Theos, GitHub Actions, or plain clang + ld64.lld.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#else
typedef signed char BOOL;
typedef long NSInteger;
typedef unsigned long NSUInteger;
typedef double CGFloat;
typedef struct { CGFloat x, y; } CGPoint;
typedef struct { CGFloat width, height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
static inline CGRect CGRectMake(CGFloat x, CGFloat y, CGFloat w, CGFloat h) {
    CGRect r; r.origin.x = x; r.origin.y = y; r.size.width = w; r.size.height = h; return r;
}
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
typedef struct objc_class *Class;
typedef struct objc_selector *SEL;
typedef struct objc_method *Method;
Class objc_getClass(const char *name);
Method class_getInstanceMethod(Class cls, SEL name);
void method_exchangeImplementations(Method m1, Method m2);
SEL sel_registerName(const char *str);
id objc_msgSend(id self, SEL op, ...);

@interface NSObject { Class isa; }
+ (id)alloc;
- (id)init;
- (BOOL)respondsToSelector:(SEL)s;
@end
@interface NSString : NSObject
+ (id)stringWithUTF8String:(const char *)s;
@end
@interface NSNumber : NSObject
- (BOOL)boolValue;
- (double)doubleValue;
@end
@interface UIColor : NSObject
+ (id)blackColor;
+ (id)clearColor;
+ (id)whiteColor;
+ (id)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a;
@end
@interface CALayer : NSObject
- (void)setCornerRadius:(CGFloat)r;
- (void)setMasksToBounds:(BOOL)m;
@end
@interface UIView : NSObject
- (id)initWithFrame:(CGRect)f;
- (void)setFrame:(CGRect)f;
- (void)setBackgroundColor:(id)c;
- (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h;
- (void)addSubview:(id)v;
- (id)layer;
@end
@interface UILabel : UIView
- (void)setText:(id)t;
- (void)setTextColor:(id)c;
- (void)setFont:(id)f;
- (void)setTextAlignment:(NSInteger)a;
@end
@interface UIFont : NSObject
+ (id)systemFontOfSize:(CGFloat)s weight:(CGFloat)w;
@end
@interface UIViewController : NSObject
- (id)view;
@end
@interface UIWindow : UIView
- (void)setWindowLevel:(double)l;
- (void)setRootViewController:(id)vc;
@end
@interface UIScreen : NSObject
+ (id)mainScreen;
- (CGRect)bounds;
@end
@interface UIDevice : NSObject
+ (id)currentDevice;
- (void)setBatteryMonitoringEnabled:(BOOL)e;
- (float)batteryLevel;
- (NSInteger)batteryState; // 0 unknown, 1 unplugged, 2 charging, 3 full
@end
@interface NSTimer : NSObject
+ (id)scheduledTimerWithTimeInterval:(double)ti target:(id)t selector:(SEL)s userInfo:(id)u repeats:(BOOL)r;
@end
#endif

#if __has_include(<UIKit/UIKit.h>)
#include <time.h>
#include <stdio.h>
#else
typedef long time_t;
struct tm { int tm_sec, tm_min, tm_hour, tm_mday, tm_mon, tm_year, tm_wday, tm_yday, tm_isdst; long tm_gmtoff; const char *tm_zone; };
time_t time(time_t *);
struct tm *localtime(const time_t *);
int snprintf(char *, unsigned long, const char *, ...);
#endif

typedef const void *CFStringRef;
typedef const void *CFTypeRef;
CFStringRef CFStringCreateWithCString(const void *alloc, const char *cStr, unsigned int encoding);
CFTypeRef CFPreferencesCopyAppValue(CFStringRef key, CFStringRef appID);
void CFRelease(CFTypeRef cf);
const void *CFNotificationCenterGetDarwinNotifyCenter(void);
typedef void (*CFNotificationCallback)(const void *center, void *observer, CFStringRef name, const void *object, const void *userInfo);
void CFNotificationCenterAddObserver(const void *center, const void *observer, CFNotificationCallback callback, CFStringRef name, const void *object, NSInteger suspensionBehavior);
extern void *_dispatch_main_q;
typedef void (*dispatch_function_t)(void *);
long long dispatch_time(long long when, long long delta);
void dispatch_after_f(long long when, void *queue, void *context, dispatch_function_t work);
void dispatch_async_f(void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZIStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- Preferences ----
static BOOL   gEnabled     = YES;
static BOOL   gShowMusic   = YES;
static BOOL   gShowBattery = YES;
static double gPillWidth   = 126.0;

static void ZILoadPrefs(void) {
    CFStringRef domain = ZIStr("com.ztr.zisland");
    struct { const char *key; int kind; void *out; } items[] = {
        { "enabled", 0, &gEnabled }, { "showMusic", 0, &gShowMusic },
        { "showBattery", 0, &gShowBattery }, { "pillWidth", 1, &gPillWidth },
    };
    for (unsigned i = 0; i < sizeof(items) / sizeof(items[0]); i++) {
        CFStringRef k = ZIStr(items[i].key);
        CFTypeRef v = CFPreferencesCopyAppValue(k, domain);
        if (v) {
            NSNumber *n = (__bridge NSNumber *)v;
            if (items[i].kind == 0) *(BOOL *)items[i].out = [n boolValue];
            else *(double *)items[i].out = [n doubleValue];
            CFRelease(v);
        }
        CFRelease(k);
    }
    CFRelease(domain);
    if (gPillWidth < 90) gPillWidth = 90;
    if (gPillWidth > 200) gPillWidth = 200;
}

// ---- Overlay ----
static UIWindow *gWindow = nil;
static UIView *gPill = nil;
static UIView *gCameraDot = nil;
static UILabel *gLeftLabel = nil;
static UILabel *gRightLabel = nil;
static UIView *gBars[4] = {0, 0, 0, 0};
static double gCurW = 126, gCurH = 34, gTick = 0;

static BOOL ZIMusicPlaying(void) {
    if (!gShowMusic) return NO;
    Class cls = objc_getClass("SBMediaController");
    if (!cls) return NO;
    id ctrl = objc_msgSend((id)cls, sel_registerName("sharedInstance"));
    if (!ctrl) return NO;
    SEL sels[] = { sel_registerName("isPlaying"), sel_registerName("_isPlaying") };
    for (int i = 0; i < 2; i++) {
        if ([ctrl respondsToSelector:sels[i]]) {
            BOOL (*fn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
            return fn(ctrl, sels[i]);
        }
    }
    return NO;
}

static void ZIUpdate(void) {
    if (!gWindow) return;
    gTick += 0.05;
    CGRect screen = [[UIScreen mainScreen] bounds];
    BOOL landscape = screen.size.width > screen.size.height;
    [gWindow setHidden:(!gEnabled || landscape)];
    if (!gEnabled || landscape) return;
    [gWindow setFrame:screen];

    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    float level = [dev batteryLevel];
    NSInteger state = [dev batteryState];
    BOOL charging = (state == 2 || state == 3);
    BOOL low = (level >= 0 && level <= 0.20f && !charging);
    BOOL music = ZIMusicPlaying();

    double targetW = gPillWidth, targetH = 34;
    if (music || charging || low) { targetW = screen.size.width - 56; if (targetW > 360) targetW = 360; targetH = 78; }
    // springy approach toward target size
    gCurW += (targetW - gCurW) * 0.22;
    gCurH += (targetH - gCurH) * 0.22;
    BOOL expanded = gCurH > 50;

    CGFloat w = (CGFloat)gCurW, h = (CGFloat)gCurH;
    [gPill setFrame:CGRectMake((screen.size.width - w) / 2.0, 11, w, h)];
    [[gPill layer] setCornerRadius:h / 2.0];

    [gCameraDot setHidden:expanded];
    [gCameraDot setFrame:CGRectMake(w - 30, (h - 11) / 2.0, 11, 11)];
    [[gCameraDot layer] setCornerRadius:5.5];

    time_t now = time(0);
    struct tm *lt = localtime(&now);
    char buf[64];
    if (music) snprintf(buf, sizeof(buf), "♪ Music");
    else if (charging) snprintf(buf, sizeof(buf), "⚡ Charging");
    else if (low) snprintf(buf, sizeof(buf), "🪫 Low battery");
    else snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gLeftLabel setText:[NSString stringWithUTF8String:buf]];
    [gLeftLabel setHidden:!expanded];
    [gLeftLabel setFrame:CGRectMake(22, (h - 24) / 2.0, w - 130, 24)];

    if (gShowBattery && level >= 0) snprintf(buf, sizeof(buf), "%d%%", (int)(level * 100 + 0.5f));
    else snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gRightLabel setText:[NSString stringWithUTF8String:buf]];
    [gRightLabel setHidden:!expanded];
    [gRightLabel setFrame:CGRectMake(w - 92, (h - 24) / 2.0, 70, 24)];

    // equalizer bars while music plays
    for (int i = 0; i < 4; i++) {
        [gBars[i] setHidden:!(expanded && music)];
        if (expanded && music) {
            double ph = gTick * 9.0 + i * 1.7;
            double bh = 8 + 14 * (0.5 + 0.5 * ((ph - (long)ph) < 0.5 ? (ph - (long)ph) * 2 : 2 - (ph - (long)ph) * 2));
            [gBars[i] setFrame:CGRectMake(w - 118 + i * 7, (h - bh) / 2.0, 4, bh)];
            [[gBars[i] layer] setCornerRadius:2];
        }
    }
}

@interface ZIslandTicker : NSObject
- (void)tick:(id)timer;
@end
@implementation ZIslandTicker
- (void)tick:(id)timer { @try { ZIUpdate(); } @catch (id e) {} }
@end

static void ZICreateOverlayInner(void);
static void ZICreateOverlay(void *ctx) {
    (void)ctx;
    @try { ZICreateOverlayInner(); } @catch (id e) { gWindow = nil; }
}
static void ZICreateOverlayInner(void) {
    if (gWindow) { ZIUpdate(); return; }
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[UIWindow alloc] initWithFrame:screen];
    [gWindow setWindowLevel:1999.0];
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:NO];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [gWindow setRootViewController:vc];

    gPill = [[UIView alloc] initWithFrame:CGRectMake(0, 11, 126, 34)];
    [gPill setBackgroundColor:[UIColor blackColor]];
    [gPill setUserInteractionEnabled:NO];
    [[gPill layer] setMasksToBounds:YES];
    [[gPill layer] setCornerRadius:17];

    gCameraDot = [[UIView alloc] initWithFrame:CGRectMake(96, 11, 11, 11)];
    [gCameraDot setBackgroundColor:[UIColor colorWithRed:0.05 green:0.08 blue:0.16 alpha:1]];
    [[gCameraDot layer] setMasksToBounds:YES];
    [gPill addSubview:gCameraDot];

    gLeftLabel = [[UILabel alloc] initWithFrame:CGRectMake(22, 27, 200, 24)];
    [gLeftLabel setTextColor:[UIColor whiteColor]];
    [gLeftLabel setFont:[UIFont systemFontOfSize:17 weight:0.4]];
    [gPill addSubview:gLeftLabel];

    gRightLabel = [[UILabel alloc] initWithFrame:CGRectMake(240, 27, 70, 24)];
    [gRightLabel setTextColor:[UIColor colorWithRed:0.3 green:0.9 blue:0.45 alpha:1]];
    [gRightLabel setFont:[UIFont systemFontOfSize:17 weight:0.4]];
    [gRightLabel setTextAlignment:2];
    [gPill addSubview:gRightLabel];

    for (int i = 0; i < 4; i++) {
        gBars[i] = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 4, 12)];
        [gBars[i] setBackgroundColor:[UIColor colorWithRed:0.3 green:0.9 blue:0.45 alpha:1]];
        [[gBars[i] layer] setMasksToBounds:YES];
        [gPill addSubview:gBars[i]];
    }

    [[vc view] addSubview:gPill];
    [gWindow setHidden:NO];
    ZIUpdate();
    static ZIslandTicker *ticker = nil;
    ticker = [[ZIslandTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:0.05 target:ticker
                                   selector:sel_registerName("tick:")
                                   userInfo:nil repeats:YES];
}

static void ZIPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    ZILoadPrefs();
    dispatch_async_f(&_dispatch_main_q, 0, ZICreateOverlay);
}


__attribute__((constructor))
static void ZIslandInit(void) {
    ZILoadPrefs();
    CFStringRef name = ZIStr("com.ztr.zisland/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                    0, ZIPrefsChanged, name, 0, 4);
    CFRelease(name);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZICreateOverlay);
}
