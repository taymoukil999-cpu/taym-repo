void *memcpy(void *, const void *, unsigned long);
// ZWeight 1.0.0 by taym/ZTR. Real 3D Touch pressure scale: pad reads
// UITouch force / maximumPossibleForce, grams estimate with
// calibration (known coin/object), tare, hold/lock, peak, history.
// Honest limits: 3D Touch measures finger pressure, not true weight;
// not an accurate scale, object alone may not register. Needs 3D
// Touch hardware (iPhone 6s Plus has it). No startup window; panel
// only from Settings toggle, card-sized window, close + auto-close.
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
@interface UIView (ZW)
- (void)setTransform:(CGAffineTransform)t;
- (BOOL)hidden;
- (void)setCenter:(CGPoint)c;
@end
@interface UILabel (ZW)
- (void)setAdjustsFontSizeToFitWidth:(BOOL)a;
- (void)setMinimumScaleFactor:(CGFloat)f;
@end
@interface UIScreen (ZW)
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
@interface NSSet : NSObject
- (id)allObjects;
@end
@interface NSNumber (ZW)
+ (id)numberWithDouble:(double)v;
@end
@interface UIView (ZWForce)
- (id)traitCollection;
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
static CFStringRef ZWStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }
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
static BOOL pEnabled = YES, pOpen = NO, pHaptic = YES;
static BOOL pShowForce = YES, pShowHistory = YES, pPeak = YES;
static long pAccent = 0, pStyle = 0, pUnit = 0, pDecimals = 1;
static double pPanelScale = 1.0, pOpacity = 0.96, pRadius = 28, pAutoClose = 10;
static double pSmoothing = 0.35, pSensitivity = 1.0;
static double pCalibKnown = 7.5;      // grams of known object (1 euro coin)
static double pGramsPerUnit = 57.7;   // calibrated grams per 1.0 force
static double ZWClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZWPref(const char *key) {
    CFStringRef d = ZWStr("com.ztr.zweight"), k = ZWStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d); return v;
}
static BOOL ZWBool(const char *key, BOOL def) {
    CFTypeRef v = ZWPref(key); if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZWNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZWPref(key); if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZWClamp(r, lo, hi);
}
void CFPreferencesSetAppValue(CFStringRef key, CFTypeRef value, CFStringRef appID);
unsigned char CFPreferencesAppSynchronize(CFStringRef appID);
static void ZWSaveNum(const char *key, double v) {
    @try {
        CFStringRef d = ZWStr("com.ztr.zweight"), k = ZWStr(key);
        NSNumber *n = [NSNumber numberWithDouble:v];
        CFPreferencesSetAppValue(k, (__bridge CFTypeRef)n, d);
        CFPreferencesAppSynchronize(d);
        CFRelease(k); CFRelease(d);
    } @catch (id e) {}
}
static void ZWLoadPrefs(void) {
    pEnabled = ZWBool("enabled", YES);
    pOpen = ZWBool("openPanel", NO);
    pHaptic = ZWBool("haptic", YES);
    pShowForce = ZWBool("showForce", YES);
    pShowHistory = ZWBool("showHistory", YES);
    pPeak = ZWBool("peakHold", YES);
    pAccent = (long)ZWNum("accent", 0, 0, 5);
    pStyle = (long)ZWNum("style", 0, 0, 2);
    pUnit = (long)ZWNum("unit", 0, 0, 1);
    pDecimals = (long)ZWNum("decimals", 1, 0, 2);
    pPanelScale = ZWNum("panelScale", 1.0, 0.8, 1.15);
    pOpacity = ZWNum("opacity", 0.96, 0.6, 1.0);
    pRadius = ZWNum("radius", 28, 8, 44);
    pAutoClose = ZWNum("autoCloseMinutes", 10, 1, 30);
    pSmoothing = ZWNum("smoothing", 0.35, 0.05, 0.9);
    pSensitivity = ZWNum("sensitivity", 1.0, 0.2, 3.0);
    pCalibKnown = ZWNum("calibKnownGrams", 7.5, 1, 500);
    pGramsPerUnit = ZWNum("gramsPerUnit", 57.7, 5, 200);
}
static UIColor *ZWC(double r, double g, double b, double a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static UIColor *ZWAccent(void) {
    switch (pAccent) {
        case 1: return ZWC(0.2,0.65,1,1);
        case 2: return ZWC(1,0.25,0.55,1);
        case 3: return ZWC(1,0.8,0.15,1);
        case 4: return ZWC(0.65,0.4,1,1);
        case 5: return ZWC(1,1,1,1);
        default: return ZWC(0.19,0.82,0.35,1);
    }
}
static UIColor *ZWBg(void) {
    if (pStyle == 1) return ZWC(0.04,0.08,0.16,pOpacity);
    if (pStyle == 2) return ZWC(0.96,0.96,0.98,pOpacity);
    return ZWC(0.07,0.07,0.09,pOpacity);
}
static UIColor *ZWFg(void) { return pStyle == 2 ? ZWC(0.05,0.05,0.07,1) : ZWC(1,1,1,1); }
static UIColor *ZWDim(void) { return pStyle == 2 ? ZWC(0.35,0.35,0.4,1) : ZWC(1,1,1,0.6); }
static void ZWHaptic(void) {
    if (!pHaptic) return;
    @try {
        Class c = objc_getClass("UIImpactFeedbackGenerator");
        if (!c) return;
        id g = objc_msgSend(objc_msgSend((id)c, sel_registerName("alloc")),
                            sel_registerName("initWithStyle:"), (long)1);
        if (g) RMsg(g, "impactOccurred");
    } @catch (id e) {}
}

// ---- scale state (real 3D Touch force) ----
static double gForce = 0, gMaxForce = 0, gSmooth = 0, gTare = 0;
static double gPeakGrams = 0, gHeldGrams = 0;
static BOOL gTouching = NO, gHeld = NO;
static char gHistory[8][64];
static long gHistoryCount = 0;
static double ZWGrams(void) {
    double f = gSmooth - gTare;
    if (f < 0) f = 0;
    return f * pGramsPerUnit * pSensitivity;
}
static void ZWFormatGrams(char *buf, unsigned long n, double grams) {
    double v = (pUnit == 1) ? grams / 28.3495 : grams;
    const char *u = (pUnit == 1) ? "oz" : "g";
    if (pDecimals == 0) snprintf(buf, n, "%.0f %s", v, u);
    else if (pDecimals == 2) snprintf(buf, n, "%.2f %s", v, u);
    else snprintf(buf, n, "%.1f %s", v, u);
}
static void ZWAddHistory(double grams) {
    char g[32]; ZWFormatGrams(g, sizeof(g), grams);
    for (long i = 7; i > 0; i--) memcpy(gHistory[i], gHistory[i-1], 64);
    snprintf(gHistory[0], 64, "%s", g);
    if (gHistoryCount < 8) gHistoryCount++;
}

// ---- panel (lazy, card-sized window only) ----
static UIWindow *gWin = nil;
static NSTimer *gTimer = nil;
static double gOpenedAt = 0;
static id gHandler = nil;
static UILabel *gReadout = nil, *gForceLabel = nil, *gStatus = nil, *gHistoryLabel = nil;
static UIView *gBarFill = nil;
static double gBarW = 0;
static void ZWClose(void);
static double ZWNow(void) { return (double)time(0); }

static UILabel *ZWLabel(UIView *host, const char *txt, CGRect f, double size,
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
static UIView *ZWButton(UIView *host, const char *txt, CGRect f, const char *action, BOOL accent) {
    UIView *b = [[UIView alloc] initWithFrame:f];
    [b setBackgroundColor:accent ? ZWAccent()
        : (pStyle == 2 ? ZWC(0,0,0,0.07) : ZWC(1,1,1,0.12))];
    [[b layer] setCornerRadius:f.size.height / 2];
    [[b layer] setMasksToBounds:YES];
    ZWLabel(b, txt, CGRectMake(4, 0, f.size.width - 8, f.size.height), 15, 0.7,
            accent ? ZWC(1,1,1,1) : ZWFg(), 1, 1);
    [b addGestureRecognizer:[[UITapGestureRecognizer alloc]
        initWithTarget:gHandler action:sel_registerName(action)]];
    [host addSubview:b];
    return b;
}
static void ZWSetStatus(const char *s) {
    if (gStatus) [gStatus setText:[NSString stringWithUTF8String:s]];
}
static void ZWRefreshUI(void) {
    @try {
        double grams = gHeld ? gHeldGrams : ZWGrams();
        if (!gHeld && grams > gPeakGrams) gPeakGrams = grams;
        char buf[64]; ZWFormatGrams(buf, sizeof(buf), grams);
        if (gReadout) [gReadout setText:[NSString stringWithUTF8String:buf]];
        if (gForceLabel) {
            char fb[128];
            if (pShowForce) {
                char pk[32]; ZWFormatGrams(pk, sizeof(pk), gPeakGrams);
                snprintf(fb, sizeof(fb), "force %.2f / max %.2f%s   peak %s",
                         gSmooth, gMaxForce, gHeld ? "   HELD" : "", pk);
            } else snprintf(fb, sizeof(fb), "%s", gHeld ? "HELD" : "");
            [gForceLabel setText:[NSString stringWithUTF8String:fb]];
        }
        if (gBarFill && gBarW > 0) {
            double ratio = gMaxForce > 0 ? ZWClamp(gSmooth / gMaxForce, 0, 1) : 0;
            CGRect f = [gBarFill frame];
            f.size.width = gBarW * ratio;
            [gBarFill setFrame:f];
        }
        if (gHistoryLabel) {
            if (!pShowHistory || gHistoryCount == 0) {
                [gHistoryLabel setText:[NSString stringWithUTF8String:
                    pShowHistory ? "History: hold a reading to save it here." : ""]];
            } else {
                char hb[512]; long off = snprintf(hb, sizeof(hb), "History: ");
                for (long i = 0; i < gHistoryCount && i < 5; i++)
                    off += snprintf(hb + off, sizeof(hb) - off, "%s%s",
                                    gHistory[i], i + 1 < gHistoryCount && i < 4 ? "  ·  " : "");
                [gHistoryLabel setText:[NSString stringWithUTF8String:hb]];
            }
        }
    } @catch (id e) {}
}

// Pressure pad: real UITouch force from 3D Touch hardware.
@interface ZWPadView : UIView
@end
@implementation ZWPadView
- (void)zwReadTouches:(id)touches {
    @try {
        double sum = 0, mx = 0; BOOL any = NO;
        id all = RMsg(touches, "allObjects");
        long n = all ? (long)((NSUInteger (*)(id, SEL))objc_msgSend)(all, sel_registerName("count")) : 0;
        for (long i = 0; i < n; i++) {
            id t = ((id (*)(id, SEL, NSUInteger))objc_msgSend)(all, sel_registerName("objectAtIndex:"), (NSUInteger)i);
            SEL fq = sel_registerName("force");
            if (t && [t respondsToSelector:fq]) {
                double f = ((double (*)(id, SEL))objc_msgSend)(t, fq);
                if (f > 0 && f < 100) { sum += f; any = YES; }
                SEL mq = sel_registerName("maximumPossibleForce");
                if ([t respondsToSelector:mq]) {
                    double m = ((double (*)(id, SEL))objc_msgSend)(t, mq);
                    if (m > mx && m < 100) mx = m;
                }
            }
        }
        gTouching = any;
        if (any) {
            gForce = sum;
            if (mx > 0) gMaxForce = mx;
            gSmooth += (gForce - gSmooth) * pSmoothing;
            if (!gHeld) ZWRefreshUI();
        }
    } @catch (id e) {}
}
- (void)touchesBegan:(id)t withEvent:(id)e { (void)e; [self zwReadTouches:t]; }
- (void)touchesMoved:(id)t withEvent:(id)e { (void)e; [self zwReadTouches:t]; }
- (void)touchesEnded:(id)t withEvent:(id)e { (void)t; (void)e; gTouching = NO; }
- (void)touchesCancelled:(id)t withEvent:(id)e { (void)t; (void)e; gTouching = NO; }
@end

static void ZWBuildPanel(void) {
    CGRect scr = [[UIScreen mainScreen] bounds];
    double W = (scr.size.width - 32) * pPanelScale;
    if (W > 380) W = 380;
    double H = 620 * pPanelScale;
    if (H > scr.size.height - 70) H = scr.size.height - 70;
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
    [card setBackgroundColor:ZWBg()];
    [[card layer] setCornerRadius:pRadius];
    [[card layer] setMasksToBounds:YES];
    [[card layer] setBorderWidth:0.5];
    [[card layer] setBorderColor:[ZWC(1,1,1,0.18) CGColor]];
    [root addSubview:card];

    double y = 20;
    ZWLabel(card, "ZWeight", CGRectMake(24, y, W - 110, 40), 32, 0.9, ZWFg(), 0, 1);
    ZWLabel(card, "3D Touch pressure scale", CGRectMake(24, y + 40, W - 48, 22), 14, 0.4, ZWDim(), 0, 1);
    UIView *close = [[UIView alloc] initWithFrame:CGRectMake(W - 62, 18, 42, 42)];
    [close setBackgroundColor:ZWAccent()];
    [[close layer] setCornerRadius:21];
    [[close layer] setMasksToBounds:YES];
    ZWLabel(close, "X", CGRectMake(0, 7, 42, 28), 20, 0.8, ZWC(1,1,1,1), 1, 1);
    [close addGestureRecognizer:[[UITapGestureRecognizer alloc]
        initWithTarget:gHandler action:sel_registerName("closeTap:")]];
    [card addSubview:close];
    y += 76;

    gReadout = ZWLabel(card, "0.0 g", CGRectMake(24, y, W - 48, 72), 58, 0.85, ZWFg(), 1, 1);
    [gReadout setAdjustsFontSizeToFitWidth:YES];
    [gReadout setMinimumScaleFactor:0.5];
    y += 76;
    gForceLabel = ZWLabel(card, "force 0.00 / max 0.00", CGRectMake(24, y, W - 48, 22), 13, 0.5, ZWDim(), 1, 1);
    y += 30;
    // force bar
    UIView *barBg = [[UIView alloc] initWithFrame:CGRectMake(24, y, W - 48, 10)];
    [barBg setBackgroundColor:(pStyle == 2 ? ZWC(0,0,0,0.08) : ZWC(1,1,1,0.12))];
    [[barBg layer] setCornerRadius:5];
    [[barBg layer] setMasksToBounds:YES];
    [barBg setUserInteractionEnabled:NO];
    [card addSubview:barBg];
    gBarW = W - 48;
    gBarFill = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 0, 10)];
    [gBarFill setBackgroundColor:ZWAccent()];
    [[gBarFill layer] setCornerRadius:5];
    [gBarFill setUserInteractionEnabled:NO];
    [barBg addSubview:gBarFill];
    y += 24;

    // pressure pad
    double padH = H - y - 196;
    if (padH < 110) padH = 110;
    ZWPadView *pad = [[ZWPadView alloc] initWithFrame:CGRectMake(24, y, W - 48, padH)];
    [pad setBackgroundColor:(pStyle == 2 ? ZWC(0,0,0,0.05) : ZWC(1,1,1,0.07))];
    [[pad layer] setCornerRadius:24];
    [[pad layer] setMasksToBounds:YES];
    [[pad layer] setBorderWidth:1.5];
    [[pad layer] setBorderColor:[ZWAccent() CGColor]];
    ZWLabel(pad, "PRESS HERE", CGRectMake(10, padH / 2 - 30, W - 68, 30), 20, 0.85, ZWFg(), 1, 1);
    ZWLabel(pad, "finger, or object + light finger press", CGRectMake(10, padH / 2 + 2, W - 68, 22), 12.5, 0.4, ZWDim(), 1, 1);
    [card addSubview:pad];
    y += padH + 14;

    double bw = (W - 72) / 3;
    ZWButton(card, "Tare", CGRectMake(24, y, bw, 46), "tareTap:", NO);
    ZWButton(card, "Hold", CGRectMake(36 + bw, y, bw, 46), "holdTap:", YES);
    ZWButton(card, "Calibrate", CGRectMake(48 + bw * 2, y, bw, 46), "calibTap:", NO);
    y += 58;
    ZWButton(card, "Clear Peak + History", CGRectMake(24, y, W - 48, 42), "clearTap:", NO);
    y += 52;
    gHistoryLabel = ZWLabel(card, "", CGRectMake(24, y, W - 48, 40), 12.5, 0.45, ZWDim(), 0, 2);
    y += 44;
    char st[256];
    snprintf(st, sizeof(st),
        "Calibrate: press with known object (Settings: %.1f g, e.g. 1 euro coin = 7.5 g) then tap Calibrate. Estimate only, not a real scale.",
        pCalibKnown);
    gStatus = ZWLabel(card, st, CGRectMake(24, y, W - 48, 52), 12, 0.4, ZWDim(), 0, 3);
    ZWRefreshUI();
}

static void ZWTick(void) {
    @try {
        if (!gWin || [gWin hidden]) return;
        if (ZWNow() - gOpenedAt > pAutoClose * 60) { ZWClose(); return; }
        if (!gTouching && gSmooth > 0.001) {
            gSmooth *= 0.6;
            if (gSmooth < 0.005) gSmooth = 0;
            if (!gHeld) ZWRefreshUI();
        }
    } @catch (id e) {}
}
static void ZWOpen(void) {
    @try {
        ZWLoadPrefs();
        if (!pEnabled) return;
        ZWBuildPanel();
        [gWin setHidden:NO];
        gOpenedAt = ZWNow();
        if (!gTimer)
            gTimer = [NSTimer scheduledTimerWithTimeInterval:0.1 target:gHandler
                        selector:sel_registerName("tick:") userInfo:nil repeats:YES];
    } @catch (id e) {}
}
static void ZWClose(void) {
    @try {
        if (gTimer) { [gTimer invalidate]; gTimer = nil; }
        if (gWin) [gWin setHidden:YES];
        gTouching = NO;
    } @catch (id e) {}
}
static void ZWOpenMain(void *u) { (void)u; ZWOpen(); }
static void ZWCloseMain(void *u) { (void)u; ZWClose(); }

@interface ZWHandler : NSObject
- (void)closeTap:(id)g; - (void)tick:(id)t; - (void)tareTap:(id)g;
- (void)holdTap:(id)g; - (void)calibTap:(id)g; - (void)clearTap:(id)g;
@end
@implementation ZWHandler
- (void)closeTap:(id)g { (void)g; ZWHaptic(); ZWClose(); }
- (void)tick:(id)t { (void)t; ZWTick(); }
- (void)tareTap:(id)g {
    (void)g; ZWHaptic();
    gTare = gSmooth; gPeakGrams = 0;
    ZWSetStatus("Tared. Reading now starts from zero at this pressure.");
    ZWRefreshUI();
}
- (void)holdTap:(id)g {
    (void)g; ZWHaptic();
    if (gHeld) {
        gHeld = NO;
        ZWSetStatus("Hold released. Live reading again.");
    } else {
        gHeldGrams = ZWGrams();
        gHeld = YES;
        ZWAddHistory(gHeldGrams);
        ZWSetStatus("Reading held and saved to history. Tap Hold again to release.");
    }
    ZWRefreshUI();
}
- (void)calibTap:(id)g {
    (void)g; ZWHaptic();
    double f = gSmooth - gTare;
    if (f < 0.05) {
        ZWSetStatus("Press the pad with the known object first, keep pressing, then tap Calibrate with another finger.");
        return;
    }
    pGramsPerUnit = ZWClamp(pCalibKnown / f, 5, 200);
    ZWSaveNum("gramsPerUnit", pGramsPerUnit);
    char st[192];
    snprintf(st, sizeof(st), "Calibrated: %.1f g at force %.2f. Saved. Still an estimate, finger pressure changes it.",
             pCalibKnown, f);
    ZWSetStatus(st);
    ZWRefreshUI();
}
- (void)clearTap:(id)g {
    (void)g; ZWHaptic();
    gPeakGrams = 0; gHistoryCount = 0; gTare = 0; gHeld = NO;
    ZWSetStatus("Peak, history, tare and hold cleared.");
    ZWRefreshUI();
}
@end

static void ZWPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    @try {
        BOOL wasOpen = pOpen;
        ZWLoadPrefs();
        if (!pEnabled || !pOpen) dispatch_async_f(&_dispatch_main_q, 0, ZWCloseMain);
        else if (pOpen && !wasOpen) dispatch_async_f(&_dispatch_main_q, 0, ZWOpenMain);
        else if (pOpen && gWin && ![gWin hidden]) dispatch_async_f(&_dispatch_main_q, 0, ZWOpenMain);
    } @catch (id e) {}
}

__attribute__((constructor))
static void ZWeightInit(void) {
    // No window/UI at startup. Panel only when user flips
    // Settings > ZWeight > Open Scale Panel.
    @try {
        gHandler = [[ZWHandler alloc] init];
        ZWLoadPrefs();
        CFStringRef name = ZWStr("com.ztr.zweight/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                        0, ZWPrefsChanged, name, 0, 4);
        CFRelease(name);
    } @catch (id e) {}
}
