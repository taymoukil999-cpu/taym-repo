void *memcpy(void *, const void *, unsigned long);
// ZLock — lock clock tweak by taym (ZTR)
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
static inline CGPoint CGPointMake(CGFloat x, CGFloat y) { CGPoint p; p.x = x; p.y = y; return p; }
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
- (void *)CGColor;
@end
@interface CALayer : NSObject
+ (id)layer;
- (void)setCornerRadius:(CGFloat)r;
- (void)setMasksToBounds:(BOOL)m;
- (void)addSublayer:(id)l;
- (void)setPath:(void *)p;
- (void)setStrokeColor:(void *)c;
- (void)setFillColor:(void *)c;
- (void)setLineWidth:(CGFloat)w;
- (void)setLineCap:(id)c;
- (void)setStrokeEnd:(CGFloat)e;
- (void)setOpacity:(float)o;
@end
@interface CAShapeLayer : CALayer
@end
@interface UIBezierPath : NSObject
+ (id)bezierPath;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void *)CGPath;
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
double sin(double);
double cos(double);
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



static BOOL gEnabled = YES, gNight = YES, gSeconds = NO, g24h = NO;
static double gClockSize = 84, gPosY = 70, gWeight = 0.6, gNightStart = 22, gNightEnd = 7;
static int gColor = 0, gDateFmt = 0, gBattStyle = 0;
static double ZPrefD(const char *key, double def, double lo, double hi) {
    CFStringRef d = ZIStr("com.ztr.zlock"), k = ZIStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d); double r = def;
    if (v) { r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v); }
    CFRelease(k); CFRelease(d);
    return r < lo ? lo : (r > hi ? hi : r);
}
static void ZLoadPrefs(void) {
    gEnabled = ZPrefD("enabled", 1, 0, 1) > 0.5;
    gNight = ZPrefD("nightTint", 1, 0, 1) > 0.5;
    gSeconds = ZPrefD("showSeconds", 0, 0, 1) > 0.5;
    g24h = ZPrefD("clock24h", 0, 0, 1) > 0.5;
    gClockSize = ZPrefD("clockSize", 84, 48, 120);
    gPosY = ZPrefD("positionY", 70, 20, 300);
    gWeight = ZPrefD("fontWeight", 0.6, 0, 1);
    gNightStart = ZPrefD("nightStart", 22, 18, 23);
    gNightEnd = ZPrefD("nightEnd", 7, 4, 10);
    gColor = (int)ZPrefD("clockColor", 0, 0, 4);
    gDateFmt = (int)ZPrefD("dateFormat", 0, 0, 2);
    gBattStyle = (int)ZPrefD("batteryStyle", 0, 0, 3);
}
static id ZClockColor(BOOL night) {
    if (night) return [UIColor colorWithRed:1 green:0.23 blue:0.19 alpha:1];
    switch (gColor) {
        case 1: return [UIColor colorWithRed:0.2 green:0.82 blue:0.4 alpha:1];
        case 2: return [UIColor colorWithRed:0.04 green:0.52 blue:1 alpha:1];
        case 3: return [UIColor colorWithRed:1 green:0.8 blue:0.25 alpha:1];
        case 4: return [UIColor colorWithRed:1 green:0.45 blue:0.75 alpha:1];
        default: return [UIColor whiteColor];
    }
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

static UIWindow *gWindow = nil;
static UILabel *gTime = nil;
static UILabel *gDate = nil;
static UILabel *gBatt = nil;
static UIView *gBarTrack = nil, *gBarFill = nil;
static CAShapeLayer *gRing = nil, *gRingBg = nil;
static BOOL gLocked = NO;
static void ZUpdate(void) {
    if (!gWindow) return;
    @try {
        Class c = objc_getClass("SBLockScreenManager");
        id agg = c ? objc_msgSend((id)c, sel_registerName("sharedInstance")) : nil;
        if (agg && [agg respondsToSelector:sel_registerName("isUILocked")]) {
            BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
            gLocked = bfn(agg, sel_registerName("isUILocked"));
        }
    } @catch (id e) {}
    [gWindow setHidden:!(gEnabled && gLocked)];
    if ([gWindow isHidden]) return;
    CGRect scr = [[UIScreen mainScreen] bounds];
    [gWindow setFrame:CGRectMake(0, gPosY, scr.size.width, gClockSize + 110)];
    time_t now = time(0);
    struct tm *lt = localtime(&now);
    char buf[64];
    int hour = g24h ? lt->tm_hour : (lt->tm_hour % 12 ? lt->tm_hour % 12 : 12);
    if (gSeconds) snprintf(buf, sizeof(buf), "%d:%02d:%02d", hour, lt->tm_min, lt->tm_sec);
    else snprintf(buf, sizeof(buf), "%d:%02d", hour, lt->tm_min);
    [gTime setText:[NSString stringWithUTF8String:buf]];
    BOOL night = gNight && (lt->tm_hour >= (int)gNightStart || lt->tm_hour < (int)gNightEnd);
    id col = ZClockColor(night);
    [gTime setTextColor:col];
    [gDate setTextColor:col];
    [gTime setFont:[UIFont systemFontOfSize:gClockSize weight:gWeight]];
    [gTime setFrame:CGRectMake(0, 24, scr.size.width, gClockSize + 16)];
    [gDate setFrame:CGRectMake(0, 0, scr.size.width, 24)];
    const char *days[7] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
    const char *mons[12] = {"January","February","March","April","May","June","July","August","September","October","November","December"};
    if (gDateFmt == 0) snprintf(buf, sizeof(buf), "%s, %s %d", days[lt->tm_wday], mons[lt->tm_mon], lt->tm_mday);
    else if (gDateFmt == 1) snprintf(buf, sizeof(buf), "%.3s %d %.3s", days[lt->tm_wday], lt->tm_mday, mons[lt->tm_mon]);
    else buf[0] = 0;
    [gDate setText:[NSString stringWithUTF8String:buf]];
    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    float lvl = [dev batteryLevel];
    NSInteger bst = [dev batteryState];
    double by = 24 + gClockSize + 22;
    [gBatt setFrame:CGRectMake(0, by + 14, scr.size.width, 22)];
    BOOL showBar = gBattStyle == 0, showRing = gBattStyle == 1;
    [gBarTrack setHidden:!showBar]; [gBarFill setHidden:!showBar];
    [gRing setOpacity:showRing ? 1 : 0]; [gRingBg setOpacity:showRing ? 1 : 0];
    [gBatt setHidden:gBattStyle == 3];
    if (lvl >= 0) {
        int pct = (int)(lvl * 100 + 0.5f);
        snprintf(buf, sizeof(buf), "%d%% %s", pct, (bst == 2 || bst == 3) ? "Charging" : "");
        [gBatt setText:[NSString stringWithUTF8String:buf]];
        [gBatt setTextColor:col];
        double bw = 180, bx = (scr.size.width - bw) / 2;
        [gBarTrack setFrame:CGRectMake(bx, by, bw, 8)];
        [[gBarTrack layer] setCornerRadius:4];
        [gBarFill setFrame:CGRectMake(bx, by, bw * lvl, 8)];
        [[gBarFill layer] setCornerRadius:4];
        [gBarFill setBackgroundColor:col];
        // ring around battery % area
        CGFloat cx = scr.size.width / 2, cy = by + 8, r = 26;
        UIBezierPath *rp = [UIBezierPath bezierPath];
        for (int j = 0; j <= 40; j++) {
            double ang = -1.5708 + 6.2832 * j / 40.0;
            CGPoint pt = CGPointMake(cx + r * cos(ang), cy + r * sin(ang));
            if (j == 0) [rp moveToPoint:pt]; else [rp addLineToPoint:pt];
        }
        [gRingBg setPath:[rp CGPath]]; [gRing setPath:[rp CGPath]];
        [gRingBg setLineWidth:5]; [gRing setLineWidth:5];
        [gRingBg setStrokeColor:[[UIColor colorWithRed:1 green:1 blue:1 alpha:0.2] CGColor]];
        [gRing setStrokeColor:[col CGColor]];
        [gRing setLineCap:[NSString stringWithUTF8String:"round"]];
        [gRing setStrokeEnd:lvl];
        if (showRing) [gBatt setFrame:CGRectMake(0, cy - 11, scr.size.width, 22)];
    }
}
@interface ZLockTicker : NSObject
- (void)tick:(id)t;
@end
@implementation ZLockTicker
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
    gWindow = [[UIWindow alloc] initWithFrame:CGRectMake(0, 70, screen.size.width, 150)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:100000.0];
    @try { [gWindow _setSecure:YES]; } @catch (id e) {}
    [gWindow setBackgroundColor:[UIColor clearColor]];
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
    gBarTrack = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 180, 8)];
    [gBarTrack setBackgroundColor:[UIColor colorWithRed:1 green:1 blue:1 alpha:0.25]];
    [gBarTrack setUserInteractionEnabled:NO];
    [[vc view] addSubview:gBarTrack];
    gBarFill = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 90, 8)];
    [gBarFill setBackgroundColor:[UIColor whiteColor]];
    [gBarFill setUserInteractionEnabled:NO];
    [[vc view] addSubview:gBarFill];
    gRingBg = [CAShapeLayer layer];
    [gRingBg setFillColor:[[UIColor clearColor] CGColor]];
    [[[vc view] layer] addSublayer:gRingBg];
    gRing = [CAShapeLayer layer];
    [gRing setFillColor:[[UIColor clearColor] CGColor]];
    [[[vc view] layer] addSublayer:gRing];
    [gWindow setHidden:YES];
    static ZLockTicker *ticker = nil;
    ticker = [[ZLockTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:1.0 target:ticker selector:sel_registerName("tick:") userInfo:nil repeats:YES];
    // poll lock state each second via SBLockStateAggregator if present
}
__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zlock/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
