void *memcpy(void *, const void *, unsigned long);
// ZFlashText 1.0.0 by taym/ZTR. Real text/media projection stage +
// flashlight sync. Honest physics: LED is one point, cannot shape
// text alone; screen+lens/mirror/stencil shapes it, torch lights it.
// No startup window; stage only from Settings toggle; close chip +
// auto-off; torch AVFoundation dlopen lazily, default OFF, guarded.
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
@interface UIView (ZFT)
- (void)setTransform:(CGAffineTransform)t;
- (BOOL)hidden;
- (void)setCenter:(CGPoint)c;
@end
@interface UILabel (ZFT)
- (void)setAdjustsFontSizeToFitWidth:(BOOL)a;
- (void)setMinimumScaleFactor:(CGFloat)f;
@end
@interface UIScreen (ZFT)
- (void)setBrightness:(CGFloat)b;
- (CGFloat)brightness;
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
static CFStringRef ZFTStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }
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
static BOOL pEnabled = YES, pOpen = NO, pFlip = NO, pMirror = NO, pStencil = NO;
static BOOL pTorch = NO, pAnimate = YES, pMaxBright = YES;
static long pMedia = 0, pColor = 0, pBg = 0, pPattern = 1;
static double pTextSize = 90, pTorchLevel = 0.8, pSpeed = 1.0, pAutoOff = 10;
static char pText[128] = "ZTR";
static double ZFTClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZFTPref(const char *key) {
    CFStringRef d = ZFTStr("com.ztr.zflashtext"), k = ZFTStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d); return v;
}
static BOOL ZFTBool(const char *key, BOOL def) {
    CFTypeRef v = ZFTPref(key); if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZFTNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZFTPref(key); if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZFTClamp(r, lo, hi);
}
static void ZFTLoadPrefs(void) {
    pEnabled = ZFTBool("enabled", YES);
    pOpen = ZFTBool("openStage", NO);
    pFlip = ZFTBool("flip180", NO);
    pMirror = ZFTBool("mirror", NO);
    pStencil = ZFTBool("stencilMode", NO);
    pTorch = ZFTBool("torchSync", NO);
    pAnimate = ZFTBool("animateText", YES);
    pMaxBright = ZFTBool("maxBrightness", YES);
    pMedia = (long)ZFTNum("media", 0, 0, 5);
    pColor = (long)ZFTNum("color", 0, 0, 6);
    pBg = (long)ZFTNum("background", 0, 0, 4);
    pPattern = (long)ZFTNum("torchPattern", 1, 0, 3);
    pTextSize = ZFTNum("textSize", 90, 30, 220);
    pTorchLevel = ZFTNum("torchLevel", 0.8, 0.05, 1.0);
    pSpeed = ZFTNum("speed", 1.0, 0.25, 3.0);
    pAutoOff = ZFTNum("autoOffMinutes", 10, 1, 60);
    CFTypeRef v = ZFTPref("customText");
    if (v) {
        const char *s = [(__bridge NSString *)v UTF8String];
        if (s && s[0]) { strncpy(pText, s, 127); pText[127] = 0; }
        CFRelease(v);
    }
}

// ---- colors ----
static UIColor *ZFTC(double r, double g, double b, double a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static UIColor *ZFTColor(void) {
    if (pStencil) return ZFTC(0,0,0,1);
    switch (pColor) {
        case 1: return ZFTC(1,1,1,1);
        case 2: return ZFTC(0.19,0.82,0.35,1);
        case 3: return ZFTC(1,0.25,0.55,1);
        case 4: return ZFTC(0.2,0.65,1,1);
        case 5: return ZFTC(1,0.8,0.15,1);
        case 6: return ZFTC(1,0.15,0.15,1);
        default: return ZFTC(0.55,1,0.65,1);
    }
}
static UIColor *ZFTBg(void) {
    if (pStencil) return ZFTC(1,1,1,1);
    switch (pBg) {
        case 1: return ZFTC(0.02,0.05,0.12,1);
        case 2: return ZFTC(0.08,0.02,0.14,1);
        case 3: return ZFTC(1,1,1,1);
        case 4: return ZFTC(0.19,0.82,0.35,1);
        default: return ZFTC(0,0,0,1);
    }
}

// ---- torch (lazy dlopen AVFoundation, guarded, default OFF) ----
static id gTorchDev = nil;
static BOOL gTorchOn = NO;
static void ZFTTorchSet(BOOL on, double level) {
    @try {
        if (!gTorchDev) {
            void *h = dlopen("/System/Library/Frameworks/AVFoundation.framework/AVFoundation", 1);
            if (!h) return;
            Class c = objc_getClass("AVCaptureDevice");
            if (!c) return;
            // AVMediaTypeVideo == @"vide"
            gTorchDev = RMsgId((id)c, "defaultDeviceWithMediaType:",
                               [NSString stringWithUTF8String:"vide"]);
            if (!gTorchDev) return;
        }
        SEL has = sel_registerName("hasTorch");
        if (![gTorchDev respondsToSelector:has]) return;
        if (!((BOOL (*)(id, SEL))objc_msgSend)(gTorchDev, has)) return;
        SEL lock = sel_registerName("lockForConfiguration:");
        if ([gTorchDev respondsToSelector:lock]) {
            id err = nil;
            ((BOOL (*)(id, SEL, id *))objc_msgSend)(gTorchDev, lock, &err);
        }
        if (on) {
            SEL s = sel_registerName("setTorchModeOnWithLevel:error:");
            if ([gTorchDev respondsToSelector:s]) {
                id err = nil;
                ((BOOL (*)(id, SEL, float, id *))objc_msgSend)(
                    gTorchDev, s, (float)ZFTClamp(level, 0.05, 1.0), &err);
                gTorchOn = YES;
            }
        } else {
            SEL s = sel_registerName("setTorchMode:");
            if ([gTorchDev respondsToSelector:s]) {
                ((void (*)(id, SEL, long))objc_msgSend)(gTorchDev, s, 0);
                gTorchOn = NO;
            }
        }
        RMsg(gTorchDev, "unlockForConfiguration");
    } @catch (id e) {}
}

// ---- stage ----
static UIWindow *gWin = nil;
static UIView *gStage = nil, *gContent = nil;
static UILabel *gLabel = nil, *gHint = nil;
static NSTimer *gTimer = nil;
static double gT = 0, gOpenedAt = 0, gSavedBright = -1;
static id gHandler = nil;

static void ZFTClose(void);
static double ZFTNow(void) { return (double)time(0); }

static void ZFTDrawMedia(UIView *host, double W, double H) {
    // media: 1 Z letter handled by label; 2 Zeo face, 3 star, 4 heart, 5 bolt
    double s = (W < H ? W : H) * 0.62;
    double x = (W - s) / 2, y = (H - s) / 2;
    CAShapeLayer *l = [CAShapeLayer layer];
    [l setFrame:CGRectMake(x, y, s, s)];
    [l setFillColor:[ZFTColor() CGColor]];
    [l setStrokeColor:[ZFTColor() CGColor]];
    UIBezierPath *p = [UIBezierPath bezierPath];
    if (pMedia == 2) { // Zeo puck: ring + eyes
        [l setFillColor:[ZFTC(0,0,0,0) CGColor]];
        [l setLineWidth:s * 0.05];
        p = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(s*0.05, s*0.05, s*0.9, s*0.9)];
        [l setPath:[p CGPath]];
        [host.layer addSublayer:l];
        for (int i = 0; i < 2; i++) {
            CAShapeLayer *e = [CAShapeLayer layer];
            [e setFrame:CGRectMake(x, y, s, s)];
            [e setFillColor:[ZFTColor() CGColor]];
            UIBezierPath *ep = [UIBezierPath bezierPathWithOvalInRect:
                CGRectMake(s*(i ? 0.60 : 0.28), s*0.38, s*0.12, s*0.12)];
            [e setPath:[ep CGPath]];
            [host.layer addSublayer:e];
        }
        return;
    } else if (pMedia == 3) { // star
        for (int i = 0; i < 10; i++) {
            double r = (i % 2 == 0) ? s * 0.48 : s * 0.20;
            double a = -1.5708 + i * 0.6283;
            CGPoint pt = CGPointMake(s/2 + r * cos(a), s/2 + r * sin(a));
            if (i == 0) [p moveToPoint:pt]; else [p addLineToPoint:pt];
        }
        [p closePath];
    } else if (pMedia == 4) { // heart
        [p moveToPoint:CGPointMake(s*0.5, s*0.88)];
        [p addCurveToPoint:CGPointMake(s*0.08, s*0.38)
              controlPoint1:CGPointMake(s*0.5, s*0.62) controlPoint2:CGPointMake(s*0.08, s*0.62)];
        [p addArcWithCenter:CGPointMake(s*0.29, s*0.34) radius:s*0.21
                 startAngle:3.14159 endAngle:0 clockwise:YES];
        [p addArcWithCenter:CGPointMake(s*0.71, s*0.34) radius:s*0.21
                 startAngle:3.14159 endAngle:0 clockwise:YES];
        [p addCurveToPoint:CGPointMake(s*0.5, s*0.88)
              controlPoint1:CGPointMake(s*0.92, s*0.62) controlPoint2:CGPointMake(s*0.5, s*0.62)];
        [p closePath];
    } else if (pMedia == 5) { // bolt
        [p moveToPoint:CGPointMake(s*0.58, s*0.04)];
        [p addLineToPoint:CGPointMake(s*0.24, s*0.56)];
        [p addLineToPoint:CGPointMake(s*0.46, s*0.56)];
        [p addLineToPoint:CGPointMake(s*0.38, s*0.96)];
        [p addLineToPoint:CGPointMake(s*0.78, s*0.42)];
        [p addLineToPoint:CGPointMake(s*0.54, s*0.42)];
        [p closePath];
    } else return;
    [l setPath:[p CGPath]];
    [host.layer addSublayer:l];
}

static void ZFTBuildStage(void) {
    CGRect scr = [[UIScreen mainScreen] bounds];
    double W = scr.size.width, H = scr.size.height;
    if (!gWin) {
        gWin = [[UIWindow alloc] initWithFrame:scr];
        [gWin setWindowLevel:2000];
        UIViewController *vc = [[UIViewController alloc] init];
        [gWin setRootViewController:vc];
        @try {
            id app = [UIApplication sharedApplication];
            id kw = [app keyWindow];
            id scene = kw ? RMsg(kw, "windowScene") : nil;
            if (scene) [gWin setWindowScene:scene];
            SEL sec = sel_registerName("_setSecure:");
            if ([gWin respondsToSelector:sec])
                ((void (*)(id, SEL, BOOL))objc_msgSend)(gWin, sec, YES);
        } @catch (id e) {}
    }
    UIView *root = [[gWin rootViewController] view];
    // clear old
    id subs = [root subviews];
    SEL cnt = sel_registerName("count");
    long n = subs ? (long)((NSUInteger (*)(id, SEL))objc_msgSend)(subs, cnt) : 0;
    for (long i = n - 1; i >= 0; i--)
        RMsg(((id (*)(id, SEL, NSUInteger))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), (NSUInteger)i), "removeFromSuperview");

    gStage = [[UIView alloc] initWithFrame:scr];
    [gStage setBackgroundColor:ZFTBg()];
    [root addSubview:gStage];
    gContent = [[UIView alloc] initWithFrame:scr];
    [gContent setUserInteractionEnabled:NO];
    [gStage addSubview:gContent];

    if (pMedia == 0 || pMedia == 1) {
        gLabel = [[UILabel alloc] initWithFrame:CGRectMake(10, H/2 - pTextSize, W - 20, pTextSize * 2)];
        [gLabel setText:[NSString stringWithUTF8String:(pMedia == 1 ? "Z" : pText)]];
        [gLabel setTextColor:ZFTColor()];
        [gLabel setFont:[UIFont systemFontOfSize:(pMedia == 1 ? 260 : pTextSize) weight:0.9]];
        [gLabel setTextAlignment:1];
        [gLabel setNumberOfLines:3];
        [gLabel setAdjustsFontSizeToFitWidth:YES];
        [gLabel setMinimumScaleFactor:0.2];
        [gContent addSubview:gLabel];
    } else {
        gLabel = nil;
        ZFTDrawMedia(gContent, W, H);
    }
    // flip / mirror for lens + mirror projection
    CGAffineTransform t = {1,0,0,1,0,0};
    if (pMirror) t.a = -1;
    if (pFlip) { t.a = -t.a; t.d = -1; }
    if (pStencil) { t.a = -t.a; } // stencil reads correct when traced/projected
    [gContent setTransform:t];

    gHint = [[UILabel alloc] initWithFrame:CGRectMake(16, H - 64, W - 32, 44)];
    [gHint setText:[NSString stringWithUTF8String:
        pStencil ? "Stencil: trace/print this, cut letters, shine flashlight through it. Tap X to close."
                 : "Dark room, max brightness. Lens/mirror flips it: use Flip/Mirror. Tap X to close."]];
    [gHint setTextColor:pStencil ? ZFTC(0,0,0,0.55) : ZFTC(1,1,1,0.55)];
    [gHint setFont:[UIFont systemFontOfSize:13 weight:0.4]];
    [gHint setTextAlignment:1];
    [gHint setNumberOfLines:2];
    [gHint setUserInteractionEnabled:NO];
    [gStage addSubview:gHint];

    // close chip (always reachable)
    UIView *close = [[UIView alloc] initWithFrame:CGRectMake(W - 64, 44, 48, 48)];
    [close setBackgroundColor:ZFTC(0.19,0.82,0.35,0.95)];
    [[close layer] setCornerRadius:24];
    [[close layer] setMasksToBounds:YES];
    UILabel *xl = [[UILabel alloc] initWithFrame:CGRectMake(0, 9, 48, 30)];
    [xl setText:[NSString stringWithUTF8String:"X"]];
    [xl setTextColor:ZFTC(1,1,1,1)];
    [xl setFont:[UIFont systemFontOfSize:22 weight:0.8]];
    [xl setTextAlignment:1];
    [xl setUserInteractionEnabled:NO];
    [close addSubview:xl];
    [close addGestureRecognizer:[[UITapGestureRecognizer alloc]
        initWithTarget:gHandler action:sel_registerName("closeTap:")]];
    [gStage addSubview:close];
}

static void ZFTTick(id self, SEL cmd) {
    (void)self; (void)cmd;
    @try {
        if (!gWin || [gWin hidden]) return;
        gT += 0.05 * pSpeed;
        if (ZFTNow() - gOpenedAt > pAutoOff * 60) { ZFTClose(); return; }
        double pulse = 0.5 + 0.5 * sin(gT * 3.14159);
        if (pAnimate && gContent) {
            double sc = 1.0 + 0.04 * sin(gT * 3.14159);
            CGAffineTransform base = {1,0,0,1,0,0};
            if (pMirror) base.a = -1;
            if (pFlip) { base.a = -base.a; base.d = -1; }
            if (pStencil) base.a = -base.a;
            base.a *= sc; base.d *= sc;
            [gContent setTransform:base];
            [gContent setAlpha:0.82 + 0.18 * pulse];
        }
        if (pTorch) {
            // pattern 0 steady, 1 pulse, 2 heartbeat, 3 slow strobe
            BOOL on = YES; double lvl = pTorchLevel;
            if (pPattern == 1) lvl = pTorchLevel * (0.25 + 0.75 * pulse);
            else if (pPattern == 2) { double ph = gT - (long)gT; on = (ph < 0.14 || (ph > 0.28 && ph < 0.42)); }
            else if (pPattern == 3) { double ph = gT - (long)gT; on = ph < 0.5; }
            ZFTTorchSet(on, lvl);
        }
    } @catch (id e) {}
}

static void ZFTOpen(void) {
    @try {
        ZFTLoadPrefs();
        if (!pEnabled) return;
        ZFTBuildStage();
        [gWin setHidden:NO];
        gOpenedAt = ZFTNow(); gT = 0;
        if (pMaxBright) {
            UIScreen *s = [UIScreen mainScreen];
            if ([s respondsToSelector:sel_registerName("brightness")]) {
                gSavedBright = [s brightness];
                [s setBrightness:1.0];
            }
        }
        if (!gTimer)
            gTimer = [NSTimer scheduledTimerWithTimeInterval:0.05 target:gHandler
                        selector:sel_registerName("tick:") userInfo:nil repeats:YES];
        if (pTorch) ZFTTorchSet(YES, pTorchLevel);
    } @catch (id e) {}
}
static void ZFTClose(void) {
    @try {
        if (gTimer) { [gTimer invalidate]; gTimer = nil; }
        if (gTorchOn) ZFTTorchSet(NO, 0);
        if (gSavedBright >= 0) { [[UIScreen mainScreen] setBrightness:gSavedBright]; gSavedBright = -1; }
        if (gWin) [gWin setHidden:YES];
    } @catch (id e) {}
}
static void ZFTOpenMain(void *u) { (void)u; ZFTOpen(); }
static void ZFTCloseMain(void *u) { (void)u; ZFTClose(); }

@interface ZFTHandler : NSObject
- (void)closeTap:(id)g;
- (void)tick:(id)t;
@end
@implementation ZFTHandler
- (void)closeTap:(id)g { (void)g; ZFTClose(); }
- (void)tick:(id)t { ZFTTick(self, @selector(tick:)); (void)t; }
@end

static void ZFTPrefsChanged(const void *center, void *observer, CFStringRef name,
                            const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    @try {
        BOOL wasOpen = pOpen;
        ZFTLoadPrefs();
        if (!pEnabled || !pOpen) dispatch_async_f(&_dispatch_main_q, 0, ZFTCloseMain);
        else if (pOpen && !wasOpen) dispatch_async_f(&_dispatch_main_q, 0, ZFTOpenMain);
        else if (pOpen && gWin && ![gWin hidden]) dispatch_async_f(&_dispatch_main_q, 0, ZFTOpenMain);
    } @catch (id e) {}
}

__attribute__((constructor))
static void ZFlashTextInit(void) {
    // No window/UI/torch at startup. Stage only when user flips
    // Settings > ZFlashText > Open Projection Stage.
    @try {
        gHandler = [[ZFTHandler alloc] init];
        ZFTLoadPrefs();
        CFStringRef name = ZFTStr("com.ztr.zflashtext/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                        0, ZFTPrefsChanged, name, 0, 4);
        CFRelease(name);
    } @catch (id e) {}
}
