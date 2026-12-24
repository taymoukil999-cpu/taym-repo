// ZNotch — free fake-notch tweak by taym (ZTR)
// Injects into SpringBoard only and draws a pass-through black notch
// overlay at the top centre of the screen, over the Home Screen,
// Lock Screen and apps. No Dynamic Island, no paid anything.
//
// Written in plain Objective-C with runtime swizzling (no Logos), so it
// builds with Theos, with GitHub Actions, or with plain clang + ld64.lld.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#else
// Minimal declarations so the file also compiles without an iOS SDK
// (used by scripts/build-local.sh with .tbd stubs in tools/stubs).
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
static inline CGPoint CGPointMake(CGFloat x, CGFloat y) { CGPoint p; p.x = x; p.y = y; return p; }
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

@interface NSObject { Class isa; }
+ (id)alloc;
- (id)init;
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
- (void)setFrame:(CGRect)f;
- (void)addSublayer:(id)layer;
- (void)setCornerRadius:(CGFloat)r;
- (void)setMasksToBounds:(BOOL)m;
@end
@interface CAShapeLayer : CALayer
- (void)setPath:(void *)path;
- (void)setFillColor:(void *)color;
@end
@interface UIBezierPath : NSObject
+ (id)bezierPath;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
- (void)closePath;
- (void *)CGPath;
@end
@interface UIView : NSObject
- (id)initWithFrame:(CGRect)f;
- (void)setFrame:(CGRect)f;
- (CGRect)frame;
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

// ---- CoreFoundation / libdispatch (declared, no headers needed) ----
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

static CFStringRef ZNStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- Preferences (defaults match the PreferenceLoader plist) ----
static BOOL   gEnabled   = YES;
static double gWidth     = 190.0;
static double gHeight    = 30.0;
static double gRadius    = 18.0;
static BOOL   gCamera    = YES;
static BOOL   gSpeaker   = YES;
static BOOL   gShowTime  = YES;

static void ZNLoadPrefs(void) {
    CFStringRef domain = ZNStr("com.ztr.znotch");
    struct { const char *key; int kind; void *out; } items[] = {
        { "enabled",  0, &gEnabled }, { "width",   1, &gWidth },
        { "height",   1, &gHeight },  { "radius",  1, &gRadius },
        { "camera",   0, &gCamera },  { "speaker", 0, &gSpeaker },
        { "showTime", 0, &gShowTime },
    };
    for (unsigned i = 0; i < sizeof(items) / sizeof(items[0]); i++) {
        CFStringRef k = ZNStr(items[i].key);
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
    if (gWidth < 100) gWidth = 100;   if (gWidth > 320) gWidth = 320;
    if (gHeight < 18) gHeight = 18;   if (gHeight > 60) gHeight = 60;
    if (gRadius < 0) gRadius = 0;     if (gRadius > 30) gRadius = 30;
}

// ---- Overlay ----
static UIWindow *gWindow = nil;
static UIView *gNotch = nil;
static CAShapeLayer *gShape = nil;
static UIView *gCameraDot = nil;
static UIView *gSpeakerSlit = nil;
static UILabel *gTimeLabel = nil;

static void ZNUpdateTime(void) {
    if (!gTimeLabel) return;
    time_t now = time(0);
    struct tm *lt = localtime(&now);
    char buf[16];
    snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gTimeLabel setText:[NSString stringWithUTF8String:buf]];
}

static void ZNUpdateLayout(void) {
    if (!gWindow) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    BOOL landscape = screen.size.width > screen.size.height;
    [gWindow setHidden:(!gEnabled || landscape)];
    if (!gEnabled || landscape) return;
    [gWindow setFrame:screen];
    CGFloat w = (CGFloat)gWidth, h = (CGFloat)gHeight, r = (CGFloat)gRadius;
    if (r > h) r = h;
    [gNotch setFrame:CGRectMake((screen.size.width - w) / 2.0, 0, w, h)];

    UIBezierPath *path = [UIBezierPath bezierPath];
    [path moveToPoint:CGPointMake(0, 0)];
    [path addLineToPoint:CGPointMake(w, 0)];
    [path addLineToPoint:CGPointMake(w, h - r)];
    [path addQuadCurveToPoint:CGPointMake(w - r, h) controlPoint:CGPointMake(w, h)];
    [path addLineToPoint:CGPointMake(r, h)];
    [path addQuadCurveToPoint:CGPointMake(0, h - r) controlPoint:CGPointMake(0, h)];
    [path closePath];
    [gShape setFrame:CGRectMake(0, 0, w, h)];
    [gShape setPath:[path CGPath]];
    [gShape setFillColor:[[UIColor blackColor] CGColor]];

    [gTimeLabel setHidden:!gShowTime];
    [gTimeLabel setFrame:CGRectMake(14, (h - 18) / 2.0, 52, 18)];
    [gSpeakerSlit setHidden:!gSpeaker];
    [gSpeakerSlit setFrame:CGRectMake((w - 38) / 2.0, (h - 5) / 2.0, 38, 5)];
    [[gSpeakerSlit layer] setCornerRadius:2.5];
    [gCameraDot setHidden:!gCamera];
    [gCameraDot setFrame:CGRectMake(w - 32, (h - 11) / 2.0, 11, 11)];
    [[gCameraDot layer] setCornerRadius:5.5];
    ZNUpdateTime();
}

@interface ZNotchTicker : NSObject
- (void)tick:(id)timer;
@end
@implementation ZNotchTicker
- (void)tick:(id)timer { ZNUpdateLayout(); }
@end

static void ZNCreateOverlay(void *ctx) {
    (void)ctx;
    if (gWindow) { ZNUpdateLayout(); return; }
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[UIWindow alloc] initWithFrame:screen];
    [gWindow setWindowLevel:1999.0]; // above status bar, below alerts
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:NO];

    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [gWindow setRootViewController:vc];

    gNotch = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 190, 30)];
    [gNotch setBackgroundColor:[UIColor clearColor]];
    [gNotch setUserInteractionEnabled:NO];
    gShape = [CAShapeLayer layer];
    [[gNotch layer] addSublayer:gShape];

    gTimeLabel = [[UILabel alloc] initWithFrame:CGRectMake(14, 6, 52, 18)];
    [gTimeLabel setTextColor:[UIColor whiteColor]];
    [gTimeLabel setFont:[UIFont systemFontOfSize:13 weight:0.3]];
    [gTimeLabel setTextAlignment:0];
    [gNotch addSubview:gTimeLabel];

    gSpeakerSlit = [[UIView alloc] initWithFrame:CGRectMake(76, 12, 38, 5)];
    [gSpeakerSlit setBackgroundColor:[UIColor colorWithRed:0.16 green:0.16 blue:0.18 alpha:1]];
    [[gSpeakerSlit layer] setMasksToBounds:YES];
    [gNotch addSubview:gSpeakerSlit];

    gCameraDot = [[UIView alloc] initWithFrame:CGRectMake(158, 9, 11, 11)];
    [gCameraDot setBackgroundColor:[UIColor colorWithRed:0.05 green:0.08 blue:0.16 alpha:1]];
    [[gCameraDot layer] setMasksToBounds:YES];
    [gNotch addSubview:gCameraDot];

    [[vc view] addSubview:gNotch];
    [gWindow setHidden:NO];
    ZNUpdateLayout();

    static ZNotchTicker *ticker = nil;
    ticker = [[ZNotchTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:1.0 target:ticker
                                   selector:sel_registerName("tick:")
                                   userInfo:nil repeats:YES];
}

static void ZNPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    ZNLoadPrefs();
    dispatch_async_f(&_dispatch_main_q, 0, ZNCreateOverlay);
}

// Swizzled SpringBoard launch: after the original runs, build the overlay.
@interface ZNotchHook : NSObject
- (void)znotch_applicationDidFinishLaunching:(id)app;
@end
@implementation ZNotchHook
- (void)znotch_applicationDidFinishLaunching:(id)app {
    [self znotch_applicationDidFinishLaunching:app]; // original, post-exchange
    dispatch_after_f(dispatch_time(0, 800LL * 1000000LL), &_dispatch_main_q, 0, ZNCreateOverlay);
}
@end

__attribute__((constructor))
static void ZNotchInit(void) {
    ZNLoadPrefs();
    Class sb = objc_getClass("SpringBoard");
    if (sb) {
        Method orig = class_getInstanceMethod(sb, sel_registerName("applicationDidFinishLaunching:"));
        Method ours = class_getInstanceMethod(objc_getClass("ZNotchHook"),
                                             sel_registerName("znotch_applicationDidFinishLaunching:"));
        if (orig && ours) method_exchangeImplementations(orig, ours);
    }
    CFStringRef name = ZNStr("com.ztr.znotch/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                    0, ZNPrefsChanged, name, 0, 4);
    CFRelease(name);
    // Fallback if injection happened after launch.
    dispatch_after_f(dispatch_time(0, 3000LL * 1000000LL), &_dispatch_main_q, 0, ZNCreateOverlay);
}
