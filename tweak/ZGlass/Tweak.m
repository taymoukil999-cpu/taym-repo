// ZGlass — Liquid Glass tweak by taym (ZTR)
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
@interface UIBlurEffect : NSObject
+ (id)effectWithStyle:(NSInteger)s;
@end
@interface UIVisualEffectView : UIView
- (id)initWithEffect:(id)e;
- (id)contentView;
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
static BOOL gEnabled = YES;
static BOOL gShowDock = YES;
static BOOL gShowTop = YES;
static double gOpacity = 0.55;
static void ZGLoadPrefs(void) {
    CFStringRef domain = ZIStr("com.ztr.zglass");
    struct { const char *key; int kind; void *out; } items[] = {
        { "enabled", 0, &gEnabled }, { "showDock", 0, &gShowDock },
        { "showTop", 0, &gShowTop }, { "opacity", 1, &gOpacity },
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
    if (gOpacity < 0.1) gOpacity = 0.1;
    if (gOpacity > 1) gOpacity = 1;
}

static UIWindow *gWindow = nil;
static UIWindow *gTopWindow = nil;
static UIView *gDock = nil;
static UIView *gTopBar = nil;
static UILabel *gClock = nil;
static UILabel *gDate = nil;
static double gTick = 0;

static id ZGMakeGlass(CGRect frame, double radius) {
    // 10 = systemUltraThinMaterialDark-ish fallback styles are safe ints
    id blur = [UIBlurEffect effectWithStyle:10];
    UIVisualEffectView *v = [[UIVisualEffectView alloc] initWithEffect:blur];
    [v setFrame:frame];
    [[v layer] setCornerRadius:radius];
    [[v layer] setMasksToBounds:YES];
    [v setAlpha:(CGFloat)gOpacity];
    // specular top highlight
    UIView *hi = [[UIView alloc] initWithFrame:CGRectMake(10, 1, frame.size.width - 20, 1.5)];
    [hi setBackgroundColor:[UIColor colorWithRed:1 green:1 blue:1 alpha:0.55]];
    [[hi layer] setCornerRadius:1];
    [[v contentView] addSubview:hi];
    return v;
}

static void ZGUpdate(void) {
    if (!gWindow) return;
    gTick += 1;
    CGRect screen = [[UIScreen mainScreen] bounds];
    BOOL landscape = screen.size.width > screen.size.height;
    [gWindow setHidden:(!gEnabled || landscape)];
    if (!gEnabled || landscape) return;
    CGFloat W = screen.size.width, H = screen.size.height;
    [gWindow setFrame:CGRectMake(14, H - 104, W - 28, 84)];
    [gTopWindow setFrame:CGRectMake(14, 34, W - 28, 46)];
    [gTopWindow setHidden:(!gEnabled || landscape || !gShowTop)];
    [gDock setHidden:!gShowDock];
    [gDock setFrame:CGRectMake(0, 0, W - 28, 84)];
    [gDock setAlpha:(CGFloat)gOpacity];
    [gTopBar setHidden:!gShowTop];
    [gTopBar setFrame:CGRectMake(0, 0, W - 28, 46)];
    [gTopBar setAlpha:(CGFloat)gOpacity];
    time_t now = time(0);
    struct tm *lt = localtime(&now);
    char buf[32];
    snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gClock setText:[NSString stringWithUTF8String:buf]];
    [gClock setFrame:CGRectMake(18, 4, 90, 26)];
    const char *days[7] = {"Sun","Mon","Tue","Wed","Thu","Fri","Sat"};
    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    float lvl = [dev batteryLevel];
    if (lvl >= 0) snprintf(buf, sizeof(buf), "%s %d/%d  🔋%d%%", days[lt->tm_wday], lt->tm_mday, lt->tm_mon + 1, (int)(lvl * 100 + 0.5f));
    else snprintf(buf, sizeof(buf), "%s %d/%d", days[lt->tm_wday], lt->tm_mday, lt->tm_mon + 1);
    [gDate setText:[NSString stringWithUTF8String:buf]];
    [gDate setFrame:CGRectMake(18, 28, 170, 16)];
}

@interface ZGlassTicker : NSObject
- (void)tick:(id)timer;
@end
@implementation ZGlassTicker
- (void)tick:(id)timer { @try { ZGUpdate(); } @catch (id e) {} }
@end

static void ZGCreateInner(void);
static void ZGCreateOverlay(void *ctx) {
    (void)ctx;
    @try { ZGCreateInner(); } @catch (id e) { gWindow = nil; }
}
static void ZGCreateInner(void) {
    if (gWindow) { ZGUpdate(); return; }
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[UIWindow alloc] initWithFrame:screen];
    [gWindow setWindowLevel:9999.0]; // above Lock Screen, below island
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:NO];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [gWindow setRootViewController:vc];

    gTopWindow = [[UIWindow alloc] initWithFrame:CGRectMake(14, 34, screen.size.width - 28, 46)];
    [gTopWindow setWindowLevel:9999.0];
    [gTopWindow setBackgroundColor:[UIColor clearColor]];
    [gTopWindow setUserInteractionEnabled:NO];
    UIViewController *tvc = [[UIViewController alloc] init];
    [[tvc view] setBackgroundColor:[UIColor clearColor]];
    [[tvc view] setUserInteractionEnabled:NO];
    [gTopWindow setRootViewController:tvc];
    gTopBar = ZGMakeGlass(CGRectMake(0, 0, screen.size.width - 28, 46), 23);
    gClock = [[UILabel alloc] initWithFrame:CGRectMake(18, 10, 90, 26)];
    [gClock setTextColor:[UIColor whiteColor]];
    [gClock setFont:[UIFont systemFontOfSize:20 weight:0.5]];
    [[(UIVisualEffectView *)gTopBar contentView] addSubview:gClock];
    gDate = [[UILabel alloc] initWithFrame:CGRectMake(18, 28, 170, 16)];
    [gDate setTextColor:[UIColor colorWithRed:1 green:1 blue:1 alpha:0.85]];
    [gDate setFont:[UIFont systemFontOfSize:11 weight:0.3]];
    [[(UIVisualEffectView *)gTopBar contentView] addSubview:gDate];
    UILabel *brand = [[UILabel alloc] initWithFrame:CGRectMake(screen.size.width - 150, 13, 110, 20)];
    [brand setText:[NSString stringWithUTF8String:"ZGlass ✦"]];
    [brand setTextColor:[UIColor whiteColor]];
    [brand setFont:[UIFont systemFontOfSize:14 weight:0.4]];
    [brand setTextAlignment:2];
    [[(UIVisualEffectView *)gTopBar contentView] addSubview:brand];
    [[tvc view] addSubview:gTopBar];
    [gTopWindow setHidden:NO];

    gDock = ZGMakeGlass(CGRectMake(0, 0, screen.size.width - 28, 84), 28);
    const char *icons[4] = { "📞", "🧭", "💬", "🎵" };
    const char *names[4] = { "Phone", "Safari", "Messages", "Music" };
    CGFloat slot = (screen.size.width - 28) / 4.0;
    for (int i = 0; i < 4; i++) {
        UIView *bubble = [[UIView alloc] initWithFrame:CGRectMake(i * slot + (slot - 58) / 2.0, 13, 58, 58)];
        [bubble setBackgroundColor:[UIColor colorWithRed:1 green:1 blue:1 alpha:0.18]];
        [[bubble layer] setCornerRadius:18];
        [[bubble layer] setMasksToBounds:YES];
        UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(0, 12, 58, 34)];
        [l setText:[NSString stringWithUTF8String:icons[i]]];
        [l setFont:[UIFont systemFontOfSize:28 weight:0.3]];
        [l setTextAlignment:1];
        [bubble addSubview:l];
        UILabel *n = [[UILabel alloc] initWithFrame:CGRectMake(i * slot, 72, slot, 12)];
        [n setText:[NSString stringWithUTF8String:names[i]]];
        [n setTextColor:[UIColor whiteColor]];
        [n setFont:[UIFont systemFontOfSize:9 weight:0.3]];
        [n setTextAlignment:1];
        [[(UIVisualEffectView *)gDock contentView] addSubview:n];
        [[(UIVisualEffectView *)gDock contentView] addSubview:bubble];
    }
    [[vc view] addSubview:gDock];
    [gWindow setHidden:NO];
    ZGUpdate();
    static ZGlassTicker *ticker = nil;
    ticker = [[ZGlassTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:1.0 target:ticker
                                   selector:sel_registerName("tick:")
                                   userInfo:nil repeats:YES];
}

static void ZGPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    ZGLoadPrefs();
    dispatch_async_f(&_dispatch_main_q, 0, ZGCreateOverlay);
}

__attribute__((constructor))
static void ZGlassInit(void) {
    ZGLoadPrefs();
    CFStringRef name = ZIStr("com.ztr.zglass/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                    0, ZGPrefsChanged, name, 0, 4);
    CFRelease(name);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZGCreateOverlay);
}
