void *memcpy(void *, const void *, unsigned long);
// ZCast 1.0.0 by taym/ZTR. Cast/mirror helper: real system AirPlay
// route picker (AVKit, dlopen lazily, guarded), media controls,
// mirroring/Wi-Fi shortcuts + TV instructions. Honest limits: iOS
// decides AirPlay/mirroring; no tweak can cast to non-AirPlay TVs
// or bypass same-Wi-Fi / TV support. No startup window; panel only
// from Settings toggle, card-sized window, close chip + auto-close.
#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <time.h>
#include <stdio.h>
#include <string.h>
#else
typedef signed char BOOL;
typedef long NSInteger;
typedef unsigned long NSUInteger;
typedef double CGFloat;
typedef struct { CGFloat x, y; } CGPoint;
typedef struct { CGFloat width, height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
typedef struct { CGFloat a, b, c, d, tx, ty; } CGAffineTransform;
static inline CGRect CGRectMake(CGFloat x, CGFloat y, CGFloat w, CGFloat h) {
    CGRect r; r.origin.x = x; r.origin.y = y; r.size.width = w; r.size.height = h; return r;
}
static inline CGPoint CGPointMake(CGFloat x, CGFloat y) { CGPoint p; p.x = x; p.y = y; return p; }
static inline CGSize CGSizeMake(CGFloat w, CGFloat h) { CGSize s; s.width = w; s.height = h; return s; }
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
typedef struct objc_class *Class;
typedef struct objc_selector *SEL;
SEL sel_registerName(const char *str);
Class objc_getClass(const char *name);
id objc_msgSend(id self, SEL op, ...);
typedef long time_t;
int snprintf(char *, unsigned long, const char *, ...);
unsigned long strlen(const char *);
void *dlopen(const char *, int);
void *dlsym(void *, const char *);
double sin(double);
double cos(double);

@interface NSObject { Class isa; }
+ (id)alloc;
- (id)init;
- (BOOL)respondsToSelector:(SEL)s;
@end
@interface NSString : NSObject
+ (id)stringWithUTF8String:(const char *)s;
+ (id)stringWithFormat:(id)fmt, ...;
- (const char *)UTF8String;
@end
@interface NSNumber : NSObject
- (BOOL)boolValue;
- (double)doubleValue;
+ (id)numberWithInt:(int)v;
@end
@interface UIColor : NSObject
+ (id)clearColor;
+ (id)whiteColor;
+ (id)blackColor;
+ (id)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a;
- (void *)CGColor;
@end
@interface CALayer : NSObject
- (void)setFrame:(CGRect)f;
- (void)setCornerRadius:(CGFloat)r;
- (void)setMasksToBounds:(BOOL)m;
- (void)addSublayer:(id)l;
- (void)setBorderWidth:(CGFloat)w;
- (void)setBorderColor:(void *)c;
- (void)setShadowColor:(void *)c;
- (void)setShadowOpacity:(float)o;
- (void)setShadowRadius:(CGFloat)r;
- (void)setShadowOffset:(CGSize)s;
- (void)renderInContext:(void *)ctx;
@end
@interface CAShapeLayer : CALayer
+ (id)layer;
- (void)setPath:(void *)p;
- (void)setStrokeColor:(void *)c;
- (void)setFillColor:(void *)c;
- (void)setLineWidth:(CGFloat)w;
- (void)setLineCap:(id)c;
- (void)setLineJoin:(id)c;
@end
@interface UIBezierPath : NSObject
+ (id)bezierPath;
+ (id)bezierPathWithOvalInRect:(CGRect)r;
+ (id)bezierPathWithRoundedRect:(CGRect)r cornerRadius:(CGFloat)cr;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
- (void)addCurveToPoint:(CGPoint)p controlPoint1:(CGPoint)c1 controlPoint2:(CGPoint)c2;
- (void)addArcWithCenter:(CGPoint)c radius:(CGFloat)r startAngle:(CGFloat)a endAngle:(CGFloat)b clockwise:(BOOL)cw;
- (void)closePath;
- (void)appendPath:(id)p;
- (void *)CGPath;
@end
@interface UIView : NSObject
- (id)initWithFrame:(CGRect)f;
- (CGRect)frame;
- (void)setFrame:(CGRect)f;
- (void)setBackgroundColor:(id)c;
- (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h;
- (void)setAlpha:(CGFloat)a;
- (void)addSubview:(id)v;
- (void)removeFromSuperview;
- (id)subviews;
- (id)layer;
- (void)setTag:(NSInteger)t;
- (NSInteger)tag;
- (void)addGestureRecognizer:(id)g;
@end
@interface UILabel : UIView
- (void)setText:(id)t;
- (void)setTextColor:(id)c;
- (void)setFont:(id)f;
- (void)setTextAlignment:(NSInteger)a;
- (void)setNumberOfLines:(NSInteger)n;
@end
@interface UIFont : NSObject
+ (id)systemFontOfSize:(CGFloat)s weight:(CGFloat)w;
@end
@interface UIGestureRecognizer : NSObject
- (id)initWithTarget:(id)t action:(SEL)a;
- (id)view;
- (NSInteger)state;
@end
@interface UITapGestureRecognizer : UIGestureRecognizer
@end
@interface UILongPressGestureRecognizer : UIGestureRecognizer
- (void)setMinimumPressDuration:(double)d;
@end
@interface UIViewController : NSObject
- (id)view;
@end
@interface UIWindow : UIView
- (void)setWindowLevel:(double)l;
- (id)rootViewController;
- (void)setRootViewController:(id)vc;
- (id)windowScene;
- (void)setWindowScene:(id)scene;
@end
@interface UIScreen : NSObject
+ (id)mainScreen;
- (CGRect)bounds;
@end
@interface UIApplication : NSObject
+ (id)sharedApplication;
- (id)keyWindow;
@end
@interface UIView (ZC)
- (void)setTransform:(CGAffineTransform)t;
- (BOOL)hidden;
- (void)setCenter:(CGPoint)c;
@end
@interface UILabel (ZC)
- (void)setAdjustsFontSizeToFitWidth:(BOOL)a;
- (void)setMinimumScaleFactor:(CGFloat)f;
@end
@interface UIScreen (ZC)
- (void)setBrightness:(CGFloat)b;
- (CGFloat)brightness;
@end
@interface NSURL : NSObject
+ (id)URLWithString:(id)s;
@end
@interface NSTimer : NSObject
+ (id)scheduledTimerWithTimeInterval:(double)ti target:(id)t selector:(SEL)s userInfo:(id)u repeats:(BOOL)r;
- (void)invalidate;
@end
#endif

typedef const void *CFStringRef;
typedef const void *CFTypeRef;
char *strncpy(char *, const char *, unsigned long);
long time(long *);

typedef const void *CFStringRef;
typedef const void *CFTypeRef;
CFStringRef CFStringCreateWithCString(const void *alloc, const char *cStr, unsigned int encoding);
CFTypeRef CFPreferencesCopyAppValue(CFStringRef key, CFStringRef appID);
void CFRelease(CFTypeRef cf);
const void *CFNotificationCenterGetDarwinNotifyCenter(void);
typedef void (*CFNotificationCallback)(const void *center, void *observer, CFStringRef name, const void *object, const void *userInfo);
void CFNotificationCenterAddObserver(const void *center, void *observer, CFNotificationCallback callback, CFStringRef name, const void *object, NSInteger suspensionBehavior);
extern void *_dispatch_main_q;
typedef void (*dispatch_function_t)(void *);
long long dispatch_time(long long when, long long delta);
void dispatch_after_f(long long when, void *queue, void *context, dispatch_function_t work);
void dispatch_async_f(void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZCStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }
static id RMsg(id o, const char *s) {
    if (!o) return nil; SEL q = sel_registerName(s);
    if (![o respondsToSelector:q]) return nil;
    return objc_msgSend(o, q);
}
static id RMsgId(id o, const char *s, id a) {
    if (!o) return nil; SEL q = sel_registerName(s);
    if (![o respondsToSelector:q]) return nil;
    return objc_msgSend(o, q, a);
}



// ---- preferences ----
static BOOL pEnabled = YES, pOpen = NO, pShowMedia = YES, pShowSteps = YES;
static BOOL pHaptic = YES, pVideoFirst = YES, pShowWifi = YES;
static long pAccent = 0, pStyle = 0;
static double pPanelScale = 1.0, pOpacity = 0.96, pRadius = 28, pAutoClose = 5;
static double ZCClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZCPref(const char *key) {
    CFStringRef d = ZCStr("com.ztr.zcast"), k = ZCStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d); return v;
}
static BOOL ZCBool(const char *key, BOOL def) {
    CFTypeRef v = ZCPref(key); if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZCNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZCPref(key); if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZCClamp(r, lo, hi);
}
static void ZCLoadPrefs(void) {
    pEnabled = ZCBool("enabled", YES);
    pOpen = ZCBool("openPanel", NO);
    pShowMedia = ZCBool("showMedia", YES);
    pShowSteps = ZCBool("showSteps", YES);
    pShowWifi = ZCBool("showWifi", YES);
    pHaptic = ZCBool("haptic", YES);
    pVideoFirst = ZCBool("videoFirst", YES);
    pAccent = (long)ZCNum("accent", 0, 0, 5);
    pStyle = (long)ZCNum("style", 0, 0, 2);
    pPanelScale = ZCNum("panelScale", 1.0, 0.8, 1.15);
    pOpacity = ZCNum("opacity", 0.96, 0.6, 1.0);
    pRadius = ZCNum("radius", 28, 8, 44);
    pAutoClose = ZCNum("autoCloseMinutes", 5, 1, 30);
}
static UIColor *ZCC(double r, double g, double b, double a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static UIColor *ZCAccent(void) {
    switch (pAccent) {
        case 1: return ZCC(0.2,0.65,1,1);
        case 2: return ZCC(1,0.25,0.55,1);
        case 3: return ZCC(1,0.8,0.15,1);
        case 4: return ZCC(0.65,0.4,1,1);
        case 5: return ZCC(1,1,1,1);
        default: return ZCC(0.19,0.82,0.35,1);
    }
}
static UIColor *ZCBg(void) {
    if (pStyle == 1) return ZCC(0.04,0.08,0.16,pOpacity);
    if (pStyle == 2) return ZCC(0.96,0.96,0.98,pOpacity);
    return ZCC(0.07,0.07,0.09,pOpacity);
}
static UIColor *ZCFg(void) { return pStyle == 2 ? ZCC(0.05,0.05,0.07,1) : ZCC(1,1,1,1); }
static UIColor *ZCDim(void) { return pStyle == 2 ? ZCC(0.35,0.35,0.4,1) : ZCC(1,1,1,0.6); }

static void ZCHaptic(void) {
    if (!pHaptic) return;
    @try {
        Class c = objc_getClass("UIImpactFeedbackGenerator");
        if (!c) return;
        id g = objc_msgSend(objc_msgSend((id)c, sel_registerName("alloc")),
                            sel_registerName("initWithStyle:"), (long)1);
        if (g) RMsg(g, "impactOccurred");
    } @catch (id e) {}
}
static void ZCOpenURL(const char *s) {
    @try {
        id app = [UIApplication sharedApplication];
        SEL q = sel_registerName("openURL:options:completionHandler:");
        if (!app || ![app respondsToSelector:q]) return;
        id url = [NSURL URLWithString:[NSString stringWithUTF8String:s]];
        if (url) objc_msgSend(app, q, url, nil, nil);
    } @catch (id e) {}
}
static void ZCMediaCmd(const char *sel) {
    ZCHaptic();
    @try {
        Class c = objc_getClass("SBMediaController");
        id mc = c ? objc_msgSend((id)c, sel_registerName("sharedInstance")) : nil;
        SEL q = sel_registerName(sel);
        if (mc && [mc respondsToSelector:q]) objc_msgSend(mc, q);
    } @catch (id e) {}
}

// ---- panel (lazy, card-sized window only) ----
static UIWindow *gWin = nil;
static NSTimer *gTimer = nil;
static double gOpenedAt = 0;
static id gHandler = nil;
static UILabel *gStatus = nil;
static void ZCClose(void);
static double ZCNow(void) { return (double)time(0); }

static UILabel *ZCLabel(UIView *host, const char *txt, CGRect f, double size,
                        double weight, UIColor *col, long align, long lines) {
    UILabel *l = [[UILabel alloc] initWithFrame:f];
    [l setText:[NSString stringWithUTF8String:txt]];
    [l setTextColor:col];
    [l setFont:[UIFont systemFontOfSize:size weight:weight]];
    [l setTextAlignment:align];
    [l setNumberOfLines:lines];
    [l setUserInteractionEnabled:NO];
    [host addSubview:l];
    return l;
}
static UIView *ZCButton(UIView *host, const char *txt, CGRect f, const char *action, BOOL accent) {
    UIView *b = [[UIView alloc] initWithFrame:f];
    [b setBackgroundColor:accent ? ZCAccent()
        : (pStyle == 2 ? ZCC(0,0,0,0.07) : ZCC(1,1,1,0.12))];
    [[b layer] setCornerRadius:f.size.height / 2];
    [[b layer] setMasksToBounds:YES];
    ZCLabel(b, txt, CGRectMake(4, 0, f.size.width - 8, f.size.height), 15, 0.7,
            accent ? ZCC(1,1,1,1) : ZCFg(), 1, 1);
    [b addGestureRecognizer:[[UITapGestureRecognizer alloc]
        initWithTarget:gHandler action:sel_registerName(action)]];
    [host addSubview:b];
    return b;
}

static void ZCBuildPanel(void) {
    CGRect scr = [[UIScreen mainScreen] bounds];
    double W = (scr.size.width - 32) * pPanelScale;
    if (W > 380) W = 380;
    double H = 540 * pPanelScale;
    if (H > scr.size.height - 80) H = scr.size.height - 80;
    double X = (scr.size.width - W) / 2, Y = (scr.size.height - H) / 2;
    if (!gWin) {
        gWin = [[UIWindow alloc] initWithFrame:CGRectMake(X, Y, W, H)];
        [gWin setWindowLevel:2000];
        [gWin setRootViewController:[[UIViewController alloc] init]];
        @try {
            id kw = [[UIApplication sharedApplication] keyWindow];
            id scene = kw ? RMsg(kw, "windowScene") : nil;
            if (scene) [gWin setWindowScene:scene];
        } @catch (id e) {}
    } else {
        [gWin setFrame:CGRectMake(X, Y, W, H)];
    }
    UIView *root = [[gWin rootViewController] view];
    id subs = [root subviews];
    long n = subs ? (long)((NSUInteger (*)(id, SEL))objc_msgSend)(subs, sel_registerName("count")) : 0;
    for (long i = n - 1; i >= 0; i--)
        RMsg(((id (*)(id, SEL, NSUInteger))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), (NSUInteger)i), "removeFromSuperview");

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(0, 0, W, H)];
    [card setBackgroundColor:ZCBg()];
    [[card layer] setCornerRadius:pRadius];
    [[card layer] setMasksToBounds:YES];
    [[card layer] setBorderWidth:0.5];
    [[card layer] setBorderColor:[ZCC(1,1,1,0.18) CGColor]];
    [root addSubview:card];

    double y = 22;
    ZCLabel(card, "ZCast", CGRectMake(24, y, W - 110, 40), 32, 0.9, ZCFg(), 0, 1);
    ZCLabel(card, "cast + mirror helper", CGRectMake(24, y + 40, W - 48, 22), 14, 0.4, ZCDim(), 0, 1);
    // close chip
    UIView *close = [[UIView alloc] initWithFrame:CGRectMake(W - 62, 20, 42, 42)];
    [close setBackgroundColor:ZCAccent()];
    [[close layer] setCornerRadius:21];
    [[close layer] setMasksToBounds:YES];
    ZCLabel(close, "X", CGRectMake(0, 7, 42, 28), 20, 0.8, ZCC(1,1,1,1), 1, 1);
    [close addGestureRecognizer:[[UITapGestureRecognizer alloc]
        initWithTarget:gHandler action:sel_registerName("closeTap:")]];
    [card addSubview:close];
    y += 78;

    // Real system AirPlay route picker (AVKit lazy dlopen, guarded)
    ZCLabel(card, "AIRPLAY ROUTE", CGRectMake(24, y, W - 48, 18), 12, 0.8, ZCDim(), 0, 1);
    y += 24;
    BOOL pickerOK = NO;
    @try {
        void *h = dlopen("/System/Library/Frameworks/AVKit.framework/AVKit", 1);
        Class pc = h ? objc_getClass("AVRoutePickerView") : nil;
        if (pc) {
            id picker = [[pc alloc] initWithFrame:CGRectMake(24, y, 64, 52)];
            if (picker) {
                SEL tint = sel_registerName("setTintColor:");
                if ([picker respondsToSelector:tint]) objc_msgSend(picker, tint, ZCAccent());
                SEL atint = sel_registerName("setActiveTintColor:");
                if ([picker respondsToSelector:atint]) objc_msgSend(picker, atint, ZCAccent());
                SEL vid = sel_registerName("setPrioritizesVideoDevices:");
                if ([picker respondsToSelector:vid])
                    ((void (*)(id, SEL, BOOL))objc_msgSend)(picker, vid, pVideoFirst);
                [card addSubview:picker];
                pickerOK = YES;
            }
        }
    } @catch (id e) {}
    ZCLabel(card, pickerOK ? "Tap the AirPlay icon, pick your TV / speaker."
                           : "AirPlay picker unavailable here: use Control Center.",
            CGRectMake(100, y + 4, W - 124, 46), 14, 0.5, ZCFg(), 0, 2);
    y += 64;

    if (pShowSteps) {
        ZCLabel(card, "SCREEN MIRRORING", CGRectMake(24, y, W - 48, 18), 12, 0.8, ZCDim(), 0, 1);
        y += 24;
        ZCLabel(card, "1. Same Wi-Fi as TV   2. Swipe down Control Center\n3. Tap Screen Mirroring   4. Pick your TV",
                CGRectMake(24, y, W - 48, 44), 14, 0.4, ZCFg(), 0, 2);
        y += 52;
    }
    if (pShowWifi) {
        ZCButton(card, "Open Wi-Fi Settings", CGRectMake(24, y, (W - 60) / 2, 46), "wifiTap:", NO);
        ZCButton(card, "AirPlay Settings", CGRectMake(36 + (W - 60) / 2, y, (W - 60) / 2, 46), "airplayTap:", NO);
        y += 58;
    }
    if (pShowMedia) {
        ZCLabel(card, "MEDIA", CGRectMake(24, y, W - 48, 18), 12, 0.8, ZCDim(), 0, 1);
        y += 24;
        double bw = (W - 72) / 3;
        ZCButton(card, "Prev", CGRectMake(24, y, bw, 46), "prevTap:", NO);
        ZCButton(card, "Play/Pause", CGRectMake(36 + bw, y, bw, 46), "playTap:", YES);
        ZCButton(card, "Next", CGRectMake(48 + bw * 2, y, bw, 46), "nextTap:", NO);
        y += 58;
    }
    gStatus = ZCLabel(card, "iOS decides AirPlay: TV must support AirPlay 2 and share your Wi-Fi. Chromecast-only TVs need their own app.",
                      CGRectMake(24, y, W - 48, 58), 12.5, 0.4, ZCDim(), 0, 3);
}

static void ZCTick(void) {
    @try {
        if (!gWin || [gWin hidden]) return;
        if (ZCNow() - gOpenedAt > pAutoClose * 60) ZCClose();
    } @catch (id e) {}
}
static void ZCOpen(void) {
    @try {
        ZCLoadPrefs();
        if (!pEnabled) return;
        ZCBuildPanel();
        [gWin setHidden:NO];
        gOpenedAt = ZCNow();
        if (!gTimer)
            gTimer = [NSTimer scheduledTimerWithTimeInterval:5 target:gHandler
                        selector:sel_registerName("tick:") userInfo:nil repeats:YES];
    } @catch (id e) {}
}
static void ZCClose(void) {
    @try {
        if (gTimer) { [gTimer invalidate]; gTimer = nil; }
        if (gWin) [gWin setHidden:YES];
    } @catch (id e) {}
}
static void ZCOpenMain(void *u) { (void)u; ZCOpen(); }
static void ZCCloseMain(void *u) { (void)u; ZCClose(); }

@interface ZCHandler : NSObject
- (void)closeTap:(id)g; - (void)tick:(id)t; - (void)wifiTap:(id)g;
- (void)airplayTap:(id)g; - (void)prevTap:(id)g; - (void)playTap:(id)g; - (void)nextTap:(id)g;
@end
@implementation ZCHandler
- (void)closeTap:(id)g { (void)g; ZCHaptic(); ZCClose(); }
- (void)tick:(id)t { (void)t; ZCTick(); }
- (void)wifiTap:(id)g { (void)g; ZCHaptic(); ZCOpenURL("prefs:root=WIFI"); }
- (void)airplayTap:(id)g { (void)g; ZCHaptic(); ZCOpenURL("prefs:root=General&path=AIRPLAY"); }
- (void)prevTap:(id)g { (void)g; ZCMediaCmd("previousTrack"); }
- (void)playTap:(id)g { (void)g; ZCMediaCmd("togglePlayPause"); }
- (void)nextTap:(id)g { (void)g; ZCMediaCmd("nextTrack"); }
@end

static void ZCPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    @try {
        BOOL wasOpen = pOpen;
        ZCLoadPrefs();
        if (!pEnabled || !pOpen) dispatch_async_f(&_dispatch_main_q, 0, ZCCloseMain);
        else if (pOpen && !wasOpen) dispatch_async_f(&_dispatch_main_q, 0, ZCOpenMain);
        else if (pOpen && gWin && ![gWin hidden]) dispatch_async_f(&_dispatch_main_q, 0, ZCOpenMain);
    } @catch (id e) {}
}

__attribute__((constructor))
static void ZCastInit(void) {
    // No window/UI/framework load at startup. Panel only when user
    // flips Settings > ZCast > Open Cast Panel.
    @try {
        gHandler = [[ZCHandler alloc] init];
        ZCLoadPrefs();
        CFStringRef name = ZCStr("com.ztr.zcast/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                        0, ZCPrefsChanged, name, 0, 4);
        CFRelease(name);
    } @catch (id e) {}
}
