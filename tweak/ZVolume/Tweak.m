// ZVolume 2.0 — drawn-speaker volume pill by taym (ZTR)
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
static inline CGSize CGSizeMake(CGFloat w, CGFloat h) { CGSize s; s.width = w; s.height = h; return s; }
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
- (void)setShadowColor:(void *)c;
- (void)setShadowOpacity:(float)o;
- (void)setShadowRadius:(CGFloat)r;
- (void)setShadowOffset:(CGSize)s;
@end
@interface CAShapeLayer : CALayer
@end
@interface UIBezierPath : NSObject
+ (id)bezierPath;
+ (id)bezierPathWithArcCenter:(CGPoint)c radius:(CGFloat)r startAngle:(CGFloat)s endAngle:(CGFloat)e clockwise:(BOOL)cw;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)closePath;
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



static BOOL gEnabled = YES, gShowPct = YES;
static double gSize = 1, gPosY = 12, gHideDelay = 1.8, gBounce = 0.5, gSpeed = 1;
static int gStyle = 1, gAccent = 0; // style 0 glass 1 black; accent color idx
static double ZPrefD(const char *key, double def, double lo, double hi) {
    CFStringRef d = ZIStr("com.ztr.zvolume"), k = ZIStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d); double r = def;
    if (v) { r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v); }
    CFRelease(k); CFRelease(d);
    return r < lo ? lo : (r > hi ? hi : r);
}
static void ZLoadPrefs(void) {
    gEnabled = ZPrefD("enabled", 1, 0, 1) > 0.5;
    gShowPct = ZPrefD("showPercent", 1, 0, 1) > 0.5;
    gSize = ZPrefD("pillSize", 1, 0.7, 1.5);
    gPosY = ZPrefD("positionY", 12, 0, 120);
    gHideDelay = ZPrefD("hideDelay", 1.8, 0.6, 5);
    gBounce = ZPrefD("bounce", 0.5, 0, 1);
    gSpeed = ZPrefD("morphSpeed", 1, 0.5, 2);
    gStyle = (int)ZPrefD("style", 1, 0, 1);
    gAccent = (int)ZPrefD("accentColor", 0, 0, 4);
}
static id ZAccent(void) {
    switch (gAccent) {
        case 1: return [UIColor colorWithRed:0.2 green:0.82 blue:0.4 alpha:1];
        case 2: return [UIColor colorWithRed:0.04 green:0.52 blue:1 alpha:1];
        case 3: return [UIColor colorWithRed:1 green:0.27 blue:0.23 alpha:1];
        case 4: return [UIColor colorWithRed:1 green:0.8 blue:0.25 alpha:1];
        default: return [UIColor whiteColor];
    }
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

static UIWindow *gWindow = nil;
static UIView *gPill = nil;
static UIView *gFill = nil;
static UILabel *gPct = nil;
static UIView *gBlack = nil, *gTrack = nil;
static CAShapeLayer *gSpeaker = nil, *gWaves = nil;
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
static void ZDrawSpeaker(double w, double h) {
    CGFloat cx = 26, cy = h / 2;
    UIBezierPath *sp = [UIBezierPath bezierPath];
    [sp moveToPoint:CGPointMake(cx - 9, cy - 4)];
    [sp addLineToPoint:CGPointMake(cx - 4, cy - 4)];
    [sp addLineToPoint:CGPointMake(cx + 3, cy - 10)];
    [sp addLineToPoint:CGPointMake(cx + 3, cy + 10)];
    [sp addLineToPoint:CGPointMake(cx - 4, cy + 4)];
    [sp addLineToPoint:CGPointMake(cx - 9, cy + 4)];
    [sp closePath];
    [gSpeaker setPath:[sp CGPath]];
    [gSpeaker setFillColor:[ZAccent() CGColor]];
    UIBezierPath *wv = [UIBezierPath bezierPath];
    for (int i = 0; i < 3; i++) {
        UIBezierPath *a = [UIBezierPath bezierPathWithArcCenter:CGPointMake(cx + 4, cy)
            radius:6 + i * 5 startAngle:-0.9 endAngle:0.9 clockwise:YES];
        (void)a;
        // append arc points manually into one path
        for (int j = 0; j <= 10; j++) {
            double ang = -0.9 + 1.8 * j / 10.0, r = 6 + i * 5;
            CGPoint pt = CGPointMake(cx + 4 + r * cos(ang), cy + r * sin(ang));
            if (j == 0) [wv moveToPoint:pt]; else [wv addLineToPoint:pt];
        }
    }
    [gWaves setPath:[wv CGPath]];
    [gWaves setStrokeColor:[ZAccent() CGColor]];
    [gWaves setLineWidth:2.2];
    [gWaves setLineCap:[NSString stringWithUTF8String:"round"]];
    double shown = gLevel <= 0.01 ? 0 : (gLevel < 0.34 ? 0.34 : (gLevel < 0.67 ? 0.67 : 1));
    [gWaves setStrokeEnd:shown];
    [gWaves setOpacity:gLevel <= 0.01 ? 0.25 : 1];
}
static void ZUpdate(void) {
    if (!gWindow) return;
    gTick += 0.016;
    BOOL show = gEnabled && gTick < gShowUntil;
    double target = show ? 1.0 : 0.6;
    double k = 260 * gSpeed * gSpeed, damp = 26 - gBounce * 12;
    gVel += ((target - gScale) * k - gVel * damp) * 0.016;
    gScale += gVel * 0.016;
    [gWindow setHidden:!show && gScale < 0.65];
    if ([gWindow isHidden]) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    double baseW = (gShowPct ? 216 : 190) * gSize, baseH = 44 * gSize;
    double w = baseW * gScale, h = baseH * gScale;
    [gWindow setFrame:CGRectMake((screen.size.width - w) / 2.0, gPosY, w, h)];
    [gPill setFrame:CGRectMake(0, 0, w, h)];
    [[gPill layer] setCornerRadius:h / 2.0];
    [gBlack setFrame:CGRectMake(0, 0, w, h)];
    [gBlack setAlpha:gStyle == 1 ? 0.92 : 0.15];
    double trackX = 56, trackW = w - trackX - (gShowPct ? 52 : 20);
    [gTrack setFrame:CGRectMake(trackX, (h - 6) / 2.0, trackW, 6)];
    [gFill setFrame:CGRectMake(trackX, (h - 6) / 2.0, trackW * gLevel, 6)];
    [gFill setBackgroundColor:ZAccent()];
    [[gFill layer] setCornerRadius:3];
    ZDrawSpeaker(w, h);
    [gPct setHidden:!gShowPct];
    if (gShowPct) {
        [gPct setFrame:CGRectMake(w - 48, (h - 20) / 2.0, 40, 20)];
        char buf[16]; snprintf(buf, sizeof(buf), "%d%%", (int)(gLevel * 100 + 0.5));
        [gPct setText:[NSString stringWithUTF8String:buf]];
        [gPct setTextColor:ZAccent()];
    }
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
        if (v >= 0 && (v - gLevel > 0.01 || gLevel - v > 0.01)) { gLevel = v; gShowUntil = gTick + gHideDelay; }
    }
    ZUpdate(); } @catch (id e) {} }
- (void)volumeChanged:(id)n {
    (void)n;
    float v = ZCurrentVolume();
    if (v >= 0) gLevel = v;
    gShowUntil = gTick + gHideDelay;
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
    gBlack = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 216, 44)];
    [gBlack setBackgroundColor:[UIColor blackColor]];
    [gBlack setUserInteractionEnabled:NO];
    [[glass contentView] addSubview:gBlack];
    gTrack = [[UIView alloc] initWithFrame:CGRectMake(56, 19, 124, 6)];
    [gTrack setBackgroundColor:[UIColor colorWithRed:1 green:1 blue:1 alpha:0.25]];
    [[gTrack layer] setCornerRadius:3];
    [[glass contentView] addSubview:gTrack];
    gFill = [[UIView alloc] initWithFrame:CGRectMake(50, 17, 60, 6)];
    [gFill setBackgroundColor:[UIColor whiteColor]];
    [[glass contentView] addSubview:gFill];
    gSpeaker = [CAShapeLayer layer];
    [[glass contentView] layer] ? [[[glass contentView] layer] addSublayer:gSpeaker] : (void)0;
    gWaves = [CAShapeLayer layer];
    [gWaves setFillColor:[[UIColor clearColor] CGColor]];
    [[[glass contentView] layer] addSublayer:gWaves];
    gPct = [[UILabel alloc] initWithFrame:CGRectMake(168, 12, 40, 20)];
    [gPct setFont:[UIFont systemFontOfSize:14 weight:0.4]];
    [gPct setTextAlignment:2];
    [[glass contentView] addSubview:gPct];
    [[gPill layer] setShadowColor:[[UIColor blackColor] CGColor]];
    [[gPill layer] setShadowOpacity:0.3];
    [[gPill layer] setShadowRadius:12];
    [[gPill layer] setShadowOffset:CGSizeMake(0, 4)];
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
