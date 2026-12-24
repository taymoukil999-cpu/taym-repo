void *memcpy(void *, const void *, unsigned long);
// ZStandBy — standby clock tweak by taym (ZTR)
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
- (BOOL)isHidden;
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
- (void)_setSecure:(BOOL)secure;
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
@interface NSNotificationCenter : NSObject
+ (id)defaultCenter;
- (void)addObserver:(id)o selector:(SEL)s name:(id)n object:(id)obj;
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
#include <string.h>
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



static BOOL gEnabled = YES;
static void ZLoadPrefs(void) {
    CFStringRef d = ZIStr("com.ztr.zstandby");
    CFStringRef k = ZIStr("enabled");
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    if (v) { gEnabled = [(__bridge NSNumber *)v boolValue]; CFRelease(v); }
    CFRelease(k); CFRelease(d);
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

static UIWindow *gWindow = nil;
static UILabel *gTime = nil;
static UILabel *gDate = nil;
static UILabel *gBatt = nil;
static BOOL gLocked = NO;
static void ZUpdate(void) {
    if (!gWindow) return;
    @try {
        Class c = objc_getClass("SBLockScreenManager");
        id agg = c ? objc_msgSend((id)c, sel_registerName("sharedInstance")) : nil;
        if (agg) {
            BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
            BOOL locked = NO;
            if ([agg respondsToSelector:sel_registerName("isUILocked")]) locked = bfn(agg, sel_registerName("isUILocked"));
            if ([agg respondsToSelector:sel_registerName("isLockScreenVisible")]) locked = locked || bfn(agg, sel_registerName("isLockScreenVisible"));
            gLocked = locked;
        }
    } @catch (id e) {}
    UIDevice *cdev = [UIDevice currentDevice];
    [cdev setBatteryMonitoringEnabled:YES];
    NSInteger cst = [cdev batteryState];
    BOOL charging = (cst == 2 || cst == 3);
    CGRect scr = [[UIScreen mainScreen] bounds];
    BOOL land = scr.size.width > scr.size.height;
    [gWindow setHidden:!(gEnabled && charging && gLocked)];
    [gWindow setFrame:CGRectMake(0, 0, scr.size.width, scr.size.height)];
    if (land) {
        [gTime setFrame:CGRectMake(30, scr.size.height/2 - 90, scr.size.width * 0.58, 150)];
        [gTime setFont:[UIFont systemFontOfSize:130 weight:0.6]];
        [gTime setTextAlignment:0];
        [gDate setFrame:CGRectMake(36, scr.size.height/2 - 130, scr.size.width * 0.58, 30)];
        [gDate setTextAlignment:0];
        [gBatt setFrame:CGRectMake(scr.size.width * 0.64, scr.size.height/2 - 60, scr.size.width * 0.32, 120)];
        [gBatt setFont:[UIFont systemFontOfSize:22 weight:0.4]];
    } else {
        [gDate setFrame:CGRectMake(0, scr.size.height * 0.30, scr.size.width, 30)];
        [gDate setTextAlignment:1];
        [gTime setFrame:CGRectMake(0, scr.size.height * 0.34, scr.size.width, 140)];
        [gTime setFont:[UIFont systemFontOfSize:110 weight:0.6]];
        [gTime setTextAlignment:1];
        [gBatt setFrame:CGRectMake(0, scr.size.height * 0.55, scr.size.width, 30)];
        [gBatt setFont:[UIFont systemFontOfSize:17 weight:0.4]];
        [gBatt setTextAlignment:1];
    }
    if ([gWindow isHidden]) return;
    time_t now = time(0);
    struct tm *lt = localtime(&now);
    char buf[64];
    snprintf(buf, sizeof(buf), "%d:%02d", lt->tm_hour % 12 ? lt->tm_hour % 12 : 12, lt->tm_min);
    [gTime setText:[NSString stringWithUTF8String:buf]];
    BOOL night = (lt->tm_hour >= 22 || lt->tm_hour < 7);
    [gTime setTextColor:night ? [UIColor colorWithRed:1 green:0.23 blue:0.19 alpha:1] : [UIColor whiteColor]];
    [gDate setTextColor:night ? [UIColor colorWithRed:1 green:0.45 blue:0.4 alpha:1] : [UIColor whiteColor]];
    const char *days[7] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
    const char *mons[12] = {"January","February","March","April","May","June","July","August","September","October","November","December"};
    snprintf(buf, sizeof(buf), "%s, %s %d", days[lt->tm_wday], mons[lt->tm_mon], lt->tm_mday);
    [gDate setText:[NSString stringWithUTF8String:buf]];
    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    float lvl = [dev batteryLevel];
    NSInteger bst = [dev batteryState];
    if (lvl >= 0) {
        int pct = (int)(lvl * 100 + 0.5f);
        int filled = pct / 10;
        char bar[16]; int bi = 0;
        for (int i = 0; i < 10; i++) { const char *ch = i < filled ? "●" : "○"; int cl = 3; memcpy(bar + bi, ch, cl); bi += cl; }
        bar[bi] = 0;
        snprintf(buf, sizeof(buf), "%s %d%% %s", bar, pct, (bst == 2 || bst == 3) ? "Charging" : "");
        [gBatt setText:[NSString stringWithUTF8String:buf]];
    }
}
@interface ZStandByTicker : NSObject
- (void)tick:(id)t;
@end
@implementation ZStandByTicker
- (void)tick:(id)t { @try { ZUpdate(); } @catch (id e) {} }
@end
static void ZLockState(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;
    // userInfo may carry state; default toggle on lock notifications handled by name check in ctor variants
    (void)u;
}
static void ZCreateInner(void);
static void ZCreate(void *ctx) { (void)ctx; @try { ZCreateInner(); } @catch (id e) { gWindow = nil; } }
static void ZCreateInner(void) {
    if (gWindow) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[UIWindow alloc] initWithFrame:CGRectMake(14, screen.size.height - 230, screen.size.width - 28, 200)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:100000.0];
    @try { [gWindow _setSecure:YES]; } @catch (id e) {}
    [gWindow setBackgroundColor:[UIColor blackColor]];
    [gWindow setUserInteractionEnabled:NO];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [gWindow setRootViewController:vc];
    gDate = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, screen.size.width, 24)];
    [gDate setTextColor:[UIColor whiteColor]];
    [gDate setFont:[UIFont systemFontOfSize:17 weight:0.4]];
    [gDate setTextAlignment:1];
    [[vc view] addSubview:gDate];
    gTime = [[UILabel alloc] initWithFrame:CGRectMake(0, 24, screen.size.width, 96)];
    [gTime setTextColor:[UIColor whiteColor]];
    [gTime setFont:[UIFont systemFontOfSize:84 weight:0.6]];
    [gTime setTextAlignment:1];
    [[vc view] addSubview:gTime];
    gBatt = [[UILabel alloc] initWithFrame:CGRectMake(0, 122, screen.size.width, 22)];
    [gBatt setTextColor:[UIColor colorWithRed:0.2 green:0.78 blue:0.35 alpha:1]];
    [gBatt setFont:[UIFont systemFontOfSize:14 weight:0.4]];
    [gBatt setTextAlignment:1];
    [[vc view] addSubview:gBatt];
    [gWindow setHidden:YES];
    static ZStandByTicker *ticker = nil;
    ticker = [[ZStandByTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:1.0 target:ticker selector:sel_registerName("tick:") userInfo:nil repeats:YES];
    // poll lock state each second via SBLockStateAggregator if present
}
__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zstandby/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
