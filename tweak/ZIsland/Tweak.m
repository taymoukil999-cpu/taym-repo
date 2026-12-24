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
- (void)setAlpha:(CGFloat)a;
- (void)addSubview:(id)v;
- (void)addGestureRecognizer:(id)g;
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
- (void)setView:(id)v;
@end
@interface UIWindow : UIView
- (void)setWindowLevel:(double)l;
- (void)setRootViewController:(id)vc;
- (id)windowScene;
- (void)setWindowScene:(id)scene;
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
@interface NSDictionary : NSObject
- (id)objectForKey:(id)k;
@end
@interface UITapGestureRecognizer : NSObject
- (id)initWithTarget:(id)t action:(SEL)a;
@end
@interface UIApplication : NSObject
+ (id)sharedApplication;
- (id)keyWindow;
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
static double gCurW = 112, gCurH = 30, gVelW = 0, gVelH = 0, gTick = 0, gExpandUntil = 0;
static int gLastState = 0;
static UIView *gArt = nil;
static UIView *gBattFill = nil;
static UILabel *gSubLabel = nil;
static UILabel *gControlsLabel = nil;
static double gManualUntil = 0, gPillX = 0, gPillY = 8;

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
    gTick += 0.016;
    CGRect screen = [[UIScreen mainScreen] bounds];
    BOOL landscape = screen.size.width > screen.size.height;
    [gWindow setHidden:(!gEnabled || landscape)];
    if (!gEnabled || landscape) return;
    

    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    float level = [dev batteryLevel];
    NSInteger state = [dev batteryState];
    BOOL charging = (state == 2 || state == 3);
    BOOL low = (level >= 0 && level <= 0.20f && !charging);
    BOOL music = ZIMusicPlaying();
    int curState = music ? 1 : (charging ? 2 : (low ? 3 : 0));
    if (curState != gLastState) {
        gLastState = curState;
        if (curState == 2 || curState == 3) gExpandUntil = gTick + 4.0; // alert, then compact
    }
    BOOL alertExpanded = (curState == 2 || curState == 3) && gTick < gExpandUntil;
    BOOL musicExpanded = music && gTick < gManualUntil;
    BOOL expanded = alertExpanded || musicExpanded;
    BOOL compact = !expanded && curState != 0;

    // Apple proportions scaled to this screen: idle ~112x30,
    // compact activity ~196x34, expanded alert ~300x62 (not full width).
    double targetW = musicExpanded ? 330 : (expanded ? 300 : (compact ? 196 : (gPillWidth > 112 ? 112 : gPillWidth)));
    double targetH = musicExpanded ? 104 : (expanded ? 62 : (compact ? 34 : 30));
    if (targetW > screen.size.width - 72) targetW = screen.size.width - 72;
    // damped spring with slight overshoot, like the real Island
    double dt = 0.016, stiff = 210, damp = 21;
    gVelW += ((targetW - gCurW) * stiff - gVelW * damp) * dt;
    gVelH += ((targetH - gCurH) * stiff - gVelH * damp) * dt;
    gCurW += gVelW * dt; gCurH += gVelH * dt;

    CGFloat w = (CGFloat)gCurW, h = (CGFloat)gCurH;
    gPillX = (screen.size.width - w) / 2.0; gPillY = 8;
    [gWindow setFrame:CGRectMake(gPillX, gPillY, w, h)];
    [gPill setFrame:CGRectMake(0, 0, w, h)];
    [[gPill layer] setCornerRadius:musicExpanded ? 32 : h / 2.0];
    double prog = 1; (void)prog;

    [gCameraDot setHidden:curState != 0];
    [gCameraDot setFrame:CGRectMake(w - 28, (h - 10) / 2.0, 10, 10)];
    [[gCameraDot layer] setCornerRadius:5];

    time_t now = time(0);
    struct tm *lt = localtime(&now);
    char buf[64];
    if (music) {
        snprintf(buf, sizeof(buf), "Music");
        @try {
            Class mc = objc_getClass("SBMediaController");
            id ctrl = mc ? objc_msgSend((id)mc, sel_registerName("sharedInstance")) : nil;
            id info = nil;
            if (ctrl && [ctrl respondsToSelector:sel_registerName("nowPlayingInfo")])
                info = objc_msgSend(ctrl, sel_registerName("nowPlayingInfo"));
            if (info) {
                id t = [info objectForKey:[NSString stringWithUTF8String:"kMRMediaRemoteNowPlayingInfoTitle"]];
                if (!t) t = [info objectForKey:[NSString stringWithUTF8String:"title"]];
                if (t) {
                    const char *(*utfFn)(id, SEL) = (const char *(*)(id, SEL))objc_msgSend;
                    const char *utf = utfFn(t, sel_registerName("UTF8String"));
                    if (utf && utf[0]) snprintf(buf, sizeof(buf), "%s", utf);
                }
            }
        } @catch (id e) {}
    }
    else if (charging) snprintf(buf, sizeof(buf), "Charging");
    else if (low) snprintf(buf, sizeof(buf), "Low battery");
    else snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gLeftLabel setText:[NSString stringWithUTF8String:buf]];
    [gLeftLabel setAlpha:(CGFloat)(curState ? 1 : 0)];
    [gLeftLabel setFrame:CGRectMake(musicExpanded ? 82 : (expanded ? 58 : 34), musicExpanded ? 20 : (h - 20) / 2.0, w - 130, 20)];

    if (gShowBattery && level >= 0) snprintf(buf, sizeof(buf), "%d%%", (int)(level * 100 + 0.5f));
    else snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gRightLabel setText:[NSString stringWithUTF8String:buf]];
    [gRightLabel setAlpha:1];
    [gRightLabel setFrame:CGRectMake(w - 76, (h - 20) / 2.0, 58, 20)];

    [gSubLabel setHidden:!musicExpanded];
    [gSubLabel setAlpha:1];
    [gSubLabel setFrame:CGRectMake(82, 42, w - 110, 18)];
    [gControlsLabel setHidden:!musicExpanded];
    [gControlsLabel setAlpha:1];
    [gControlsLabel setFrame:CGRectMake(82, h - 34, w - 110, 26)];

    // artwork / status disc, grows with the island
    double art = musicExpanded ? 54 : (expanded ? 40 : 22);
    [gArt setHidden:curState == 0];
    [gArt setFrame:CGRectMake(14, musicExpanded ? 16 : (h - art) / 2.0, art, art)];
    [[gArt layer] setCornerRadius:musicExpanded ? 14 : art / 2.0];
    [gArt setBackgroundColor: music ? [UIColor colorWithRed:0.98 green:0.25 blue:0.35 alpha:1]
        : (low ? [UIColor colorWithRed:1 green:0.23 blue:0.19 alpha:1]
               : [UIColor colorWithRed:0.2 green:0.78 blue:0.35 alpha:1])];

    // battery fill inside the expanded alert
    [gBattFill setHidden:!(expanded && level >= 0)];
    if (expanded && level >= 0) {
        [gBattFill setFrame:CGRectMake(58, h - 16, (w - 116) * level, 4)];
        [[gBattFill layer] setCornerRadius:2];
    }

    for (int i = 0; i < 4; i++) {
        [gBars[i] setHidden:!music];
        if (music) {
            double ph = gTick * 2.2 + i * 0.28;
            double frac = ph - (long)ph;
            double bh = 5 + 11 * (frac < 0.5 ? frac * 2 : 2 - frac * 2);
            double bx = expanded ? (w - 52 + i * 6) : (w - 40 + i * 6);
            [gBars[i] setFrame:CGRectMake(bx, (h - bh) / 2.0, 3.5, bh)];
            [[gBars[i] layer] setCornerRadius:1.75];
        }
    }
}

@interface ZIslandRootView : UIView
- (id)hitTest:(CGPoint)point withEvent:(id)event;
@end
@implementation ZIslandRootView
- (id)hitTest:(CGPoint)point withEvent:(id)event {
    (void)event;
    if (point.x >= 0 && point.x <= gCurW &&
        point.y >= 0 && point.y <= gCurH) return gPill;
    return nil;
}
@end
@interface ZIslandTicker : NSObject
- (void)tap:(id)g;
- (void)tick:(id)timer;
@end
@implementation ZIslandTicker
- (void)tick:(id)timer { @try { ZIUpdate(); } @catch (id e) {} }
- (void)tap:(id)g { (void)g; gManualUntil = (gTick < gManualUntil) ? 0 : gTick + 6.0; }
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
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:10000.0]; // above Lock Screen, pill-sized window only
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:YES];
    UIViewController *vc = [[UIViewController alloc] init];
    ZIslandRootView *root = [[ZIslandRootView alloc] initWithFrame:screen];
    [root setBackgroundColor:[UIColor clearColor]];
    [vc setView:root];
    [gWindow setRootViewController:vc];

    gPill = [[UIView alloc] initWithFrame:CGRectMake(0, 11, 126, 34)];
    [gPill setBackgroundColor:[UIColor blackColor]];
    [gPill setUserInteractionEnabled:YES];
    [[gPill layer] setMasksToBounds:YES];
    [[gPill layer] setCornerRadius:17];

    gCameraDot = [[UIView alloc] initWithFrame:CGRectMake(96, 11, 11, 11)];
    [gCameraDot setBackgroundColor:[UIColor colorWithRed:0.05 green:0.08 blue:0.16 alpha:1]];
    [[gCameraDot layer] setMasksToBounds:YES];
    [gPill addSubview:gCameraDot];

    gLeftLabel = [[UILabel alloc] initWithFrame:CGRectMake(22, 27, 200, 24)];
    [gLeftLabel setTextColor:[UIColor whiteColor]];
    [gLeftLabel setFont:[UIFont systemFontOfSize:14 weight:0.4]];
    [gPill addSubview:gLeftLabel];

    gRightLabel = [[UILabel alloc] initWithFrame:CGRectMake(240, 27, 70, 24)];
    [gRightLabel setTextColor:[UIColor colorWithRed:0.3 green:0.9 blue:0.45 alpha:1]];
    [gRightLabel setFont:[UIFont systemFontOfSize:14 weight:0.4]];
    [gRightLabel setTextAlignment:2];
    [gPill addSubview:gRightLabel];

    gSubLabel = [[UILabel alloc] initWithFrame:CGRectMake(82, 42, 200, 18)];
    [gSubLabel setText:[NSString stringWithUTF8String:"Now Playing"]];
    [gSubLabel setTextColor:[UIColor colorWithRed:0.62 green:0.62 blue:0.66 alpha:1]];
    [gSubLabel setFont:[UIFont systemFontOfSize:12 weight:0.2]];
    [gPill addSubview:gSubLabel];
    gControlsLabel = [[UILabel alloc] initWithFrame:CGRectMake(82, 70, 200, 26)];
    [gControlsLabel setText:[NSString stringWithUTF8String:"⏮    ⏸    ⏭"]];
    [gControlsLabel setTextColor:[UIColor whiteColor]];
    [gControlsLabel setFont:[UIFont systemFontOfSize:20 weight:0.3]];
    [gPill addSubview:gControlsLabel];
    gArt = [[UIView alloc] initWithFrame:CGRectMake(11, 4, 22, 22)];
    [[gArt layer] setMasksToBounds:YES];
    [gPill addSubview:gArt];
    gBattFill = [[UIView alloc] initWithFrame:CGRectMake(58, 46, 100, 4)];
    [gBattFill setBackgroundColor:[UIColor colorWithRed:0.2 green:0.78 blue:0.35 alpha:1]];
    [[gBattFill layer] setMasksToBounds:YES];
    [gPill addSubview:gBattFill];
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
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:ticker action:sel_registerName("tap:")];
    [gPill addGestureRecognizer:tap];
    [NSTimer scheduledTimerWithTimeInterval:0.016 target:ticker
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
