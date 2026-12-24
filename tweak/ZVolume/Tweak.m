// ZVolume — volume pill tweak by taym (ZTR)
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
    CFStringRef d = ZIStr("com.ztr.zvolume");
    CFStringRef k = ZIStr("enabled");
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    if (v) { gEnabled = [(__bridge NSNumber *)v boolValue]; CFRelease(v); }
    CFRelease(k); CFRelease(d);
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

static UIWindow *gWindow = nil;
static UIView *gPill = nil;
static UIView *gFill = nil;
static UILabel *gIcon = nil;
static double gShowUntil = 0, gTick = 0, gScale = 0.6, gVel = 0, gLevel = 0.5;

static float ZCurrentVolume(void) {
    @try {
        Class c = objc_getClass("AVSystemController");
        id ctrl = c ? objc_msgSend((id)c, sel_registerName("sharedAVSystemController")) : nil;
        if (ctrl) {
            float (*fn)(id, SEL, const char *) = (float (*)(id, SEL, const char *))objc_msgSend;
            float v = fn(ctrl, sel_registerName("getVolumeForCategory:"), "Audio/Video");
            if (v >= 0 && v <= 1) return v;
        }
    } @catch (id e) {}
    return -1;
}
static void ZUpdate(void) {
    if (!gWindow) return;
    gTick += 0.016;
    BOOL show = gEnabled && gTick < gShowUntil;
    double target = show ? 1.0 : 0.6;
    gVel += ((target - gScale) * 260 - gVel * 22) * 0.016;
    gScale += gVel * 0.016;
    [gWindow setHidden:!show && gScale < 0.65];
    if ([gWindow isHidden]) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    double w = 190 * gScale, h = 40 * gScale;
    [gWindow setFrame:CGRectMake((screen.size.width - w) / 2.0, 12, w, h)];
    [gPill setFrame:CGRectMake(0, 0, w, h)];
    [[gPill layer] setCornerRadius:h / 2.0];
    [gIcon setFrame:CGRectMake(14, (h - 22) / 2.0, 30, 22)];
    [gIcon setText:[NSString stringWithUTF8String:gLevel <= 0.01 ? "🔇" : (gLevel < 0.5 ? "🔉" : "🔊")]];
    double trackW = w - 66;
    [gFill setFrame:CGRectMake(50, (h - 6) / 2.0, trackW * gLevel, 6)];
    [[gFill layer] setCornerRadius:3];
}
@interface ZVolumeTicker : NSObject
- (void)tick:(id)t;
- (void)volumeChanged:(id)n;
@end
@implementation ZVolumeTicker
- (void)tick:(id)t { @try {
    static int poll = 0;
    if (++poll >= 12) { poll = 0;
        float v = ZCurrentVolume();
        if (v >= 0 && (v - gLevel > 0.01 || gLevel - v > 0.01)) { gLevel = v; gShowUntil = gTick + 1.8; }
    }
    ZUpdate(); } @catch (id e) {} }
- (void)volumeChanged:(id)n {
    (void)n;
    float v = ZCurrentVolume();
    if (v >= 0) gLevel = v;
    gShowUntil = gTick + 1.8;
}
@end
static void ZCreateInner(void);
static void ZCreate(void *ctx) { (void)ctx; @try { ZCreateInner(); } @catch (id e) { gWindow = nil; } }
static void ZCreateInner(void) {
    if (gWindow) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[UIWindow alloc] initWithFrame:CGRectMake((screen.size.width - 190) / 2.0, 12, 190, 40)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:10000.0];
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:NO];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [gWindow setRootViewController:vc];
    id blur = [UIBlurEffect effectWithStyle:10];
    UIVisualEffectView *glass = [[UIVisualEffectView alloc] initWithEffect:blur];
    gPill = glass;
    [[gPill layer] setMasksToBounds:YES];
    [[vc view] addSubview:gPill];
    UIView *track = [[UIView alloc] initWithFrame:CGRectMake(50, 17, 124, 6)];
    [track setBackgroundColor:[UIColor colorWithRed:1 green:1 blue:1 alpha:0.25]];
    [[track layer] setCornerRadius:3];
    [[glass contentView] addSubview:track];
    gFill = [[UIView alloc] initWithFrame:CGRectMake(50, 17, 60, 6)];
    [gFill setBackgroundColor:[UIColor whiteColor]];
    [[glass contentView] addSubview:gFill];
    gIcon = [[UILabel alloc] initWithFrame:CGRectMake(14, 9, 30, 22)];
    [gIcon setFont:[UIFont systemFontOfSize:16 weight:0.3]];
    [[glass contentView] addSubview:gIcon];
    [gWindow setHidden:YES];
    static ZVolumeTicker *ticker = nil;
    ticker = [[ZVolumeTicker alloc] init];
    [[NSNotificationCenter defaultCenter] addObserver:ticker selector:sel_registerName("volumeChanged:")
        name:[NSString stringWithUTF8String:"AVSystemController_SystemVolumeDidChangeNotification"] object:nil];
    [NSTimer scheduledTimerWithTimeInterval:0.016 target:ticker selector:sel_registerName("tick:") userInfo:nil repeats:YES];
}
__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zvolume/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
