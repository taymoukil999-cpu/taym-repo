void *memcpy(void *, const void *, unsigned long);
// ZFace 2.0 — morphy Face ID animation by taym (ZTR)
// Apple-style Face ID glyph: black pill spring-morphs open on the lock
// screen, vector face brackets scan, eyes blink, scan line sweeps; on
// unlock the face smiles, a green check draws itself, pill morphs shut.
// NOT real Face ID authentication (6s Plus has no TrueDepth camera);
// Touch ID / passcode still unlocks. Deep live Settings customization.
// Touch pass-through, small safe window, no SpringBoard launch hook.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <math.h>
#include <sys/time.h>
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
double sin(double);
double cos(double);
struct timeval { long tv_sec; long tv_usec; };
int gettimeofday(struct timeval *, void *);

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
- (long)longValue;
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
- (void)setLineJoin:(id)c;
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
+ (id)bezierPathWithOvalInRect:(CGRect)r;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
- (void *)CGPath;
@end
@interface UIView : NSObject
- (id)initWithFrame:(CGRect)f;
- (void)setFrame:(CGRect)f;
- (void)setBackgroundColor:(id)c;
- (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h;
- (void)setAlpha:(CGFloat)a;
- (void)addSubview:(id)v;
- (id)layer;
@end
@interface UIViewController : NSObject
- (id)view;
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
@interface UIApplication : NSObject
+ (id)sharedApplication;
- (id)keyWindow;
@end
@interface NSTimer : NSObject
+ (id)scheduledTimerWithTimeInterval:(double)ti target:(id)t selector:(SEL)s userInfo:(id)u repeats:(BOOL)r;
@end
#endif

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
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZIStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences (all live-applied, all clamped) ----
static BOOL pEnabled = YES, pScanLine = YES, pBlink = YES, pPulse = YES;
static BOOL pCelebration = YES, pHaptic = YES, pLockOnly = YES;
static double pMorphSize = 1.0, pMorphSpeed = 1.0, pBounce = 0.5;
static double pPosY = 10, pCorner = 34, pScanSpeed = 0.9;
static double pCelebDur = 1.2, pLineWidth = 1.0, pPillAlpha = 1.0;
static long pFaceColor = 0;

static double ZClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZPref(const char *key) {
    CFStringRef d = ZIStr("com.ztr.zface");
    CFStringRef k = ZIStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d);
    return v;
}
static BOOL ZPrefBool(const char *key, BOOL def) {
    CFTypeRef v = ZPref(key);
    if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZPrefNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZPref(key);
    if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZClamp(r, lo, hi);
}
static void ZLoadPrefs(void) {
    pEnabled     = ZPrefBool("enabled", YES);
    pScanLine    = ZPrefBool("scanLine", YES);
    pBlink       = ZPrefBool("blink", YES);
    pPulse       = ZPrefBool("bracketPulse", YES);
    pCelebration = ZPrefBool("celebration", YES);
    pHaptic      = ZPrefBool("haptic", YES);
    pLockOnly    = ZPrefBool("lockOnly", YES);
    pMorphSize   = ZPrefNum("morphSize", 1.0, 0.7, 1.5);
    pMorphSpeed  = ZPrefNum("morphSpeed", 1.0, 0.5, 2.0);
    pBounce      = ZPrefNum("springBounce", 0.5, 0.0, 1.0);
    pPosY        = ZPrefNum("positionY", 10, 0, 80);
    pCorner      = ZPrefNum("cornerRadius", 34, 0, 44);
    pScanSpeed   = ZPrefNum("scanSpeed", 0.9, 0.3, 2.5);
    pCelebDur    = ZPrefNum("celebrationDuration", 1.2, 0.6, 2.5);
    pLineWidth   = ZPrefNum("lineWidth", 1.0, 0.6, 1.8);
    pPillAlpha   = ZPrefNum("pillAlpha", 1.0, 0.5, 1.0);
    pFaceColor   = (long)ZPrefNum("faceColor", 0, 0, 4);
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

static UIWindow *gWindow = nil;
static UIView *gPill = nil, *gScan = nil;
static CAShapeLayer *gBrackets = nil, *gEyeL = nil, *gEyeR = nil;
static CAShapeLayer *gNose = nil, *gMouth = nil, *gCheck = nil;
static BOOL gLocked = NO;
static int gState = 0, gTick = 0; // 0 hidden/idle, 1 scanning, 2 celebration
static double gW = 90, gH = 34, gVW = 0, gVH = 0;
static double gCelebrate = 0, gStart = 0;

static double ZNow(void) {
    struct timeval tv; gettimeofday(&tv, 0);
    return tv.tv_sec + tv.tv_usec / 1000000.0;
}
static id ZC(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static id ZFaceColor(void) {
    switch (pFaceColor) {
        case 1: return ZC(0.2, 0.82, 0.4, 1);   // green
        case 2: return ZC(0.25, 0.55, 1, 1);    // blue
        case 3: return ZC(1, 0.3, 0.28, 1);     // red
        case 4: return ZC(1, 0.8, 0.3, 1);      // gold
        default: return [UIColor whiteColor];
    }
}
static void ZHaptic(void) {
    if (!pHaptic) return;
    @try {
        Class c = objc_getClass("UIImpactFeedbackGenerator");
        if (!c) return;
        id gen = objc_msgSend((id)c, sel_registerName("alloc"));
        id (*initFn)(id, SEL, long) = (id (*)(id, SEL, long))objc_msgSend;
        gen = initFn(gen, sel_registerName("initWithStyle:"), 1); // medium
        if (gen) objc_msgSend(gen, sel_registerName("impactOccurred"));
    } @catch (id e) {}
}

static void ZDrawFace(double t, double smile, double blink) {
    CGFloat cx = gW / 2, cy = gH / 2;
    CGFloat s = gH / 64.0;
    CGFloat half = 21 * s, arm = 10 * s, r = 7 * s;
    if (gState == 1 && pPulse) half *= 1 + 0.05 * sin(t * 5.2);
    UIBezierPath *b = [UIBezierPath bezierPath];
    CGFloat xs[4] = {cx-half, cx+half, cx+half, cx-half};
    CGFloat ys[4] = {cy-half, cy-half, cy+half, cy+half};
    CGFloat dx[4] = {1, -1, -1, 1};
    CGFloat dy[4] = {1, 1, -1, -1};
    for (int i = 0; i < 4; i++) {
        [b moveToPoint:CGPointMake(xs[i] + dx[i]*arm, ys[i])];
        [b addLineToPoint:CGPointMake(xs[i] + dx[i]*r, ys[i])];
        [b addQuadCurveToPoint:CGPointMake(xs[i], ys[i] + dy[i]*r)
                  controlPoint:CGPointMake(xs[i], ys[i])];
        [b addLineToPoint:CGPointMake(xs[i], ys[i] + dy[i]*arm)];
    }
    id col = gState == 2 ? ZC(0.2, 0.82, 0.4, 1) : ZFaceColor();
    [gBrackets setPath:[b CGPath]];
    [gBrackets setLineWidth:(3.2 * s + 0.6) * pLineWidth];
    [gBrackets setStrokeColor:[col CGColor]];

    CGFloat eyeY = cy - 6 * s, eyeDX = 9 * s;
    CGFloat eyeH = (5.5 * (1 - blink) + 0.8) * s;
    [gEyeL setPath:[[UIBezierPath bezierPathWithOvalInRect:
        CGRectMake(cx - eyeDX - 2.4*s, eyeY - eyeH/2, 4.8*s, eyeH)] CGPath]];
    [gEyeR setPath:[[UIBezierPath bezierPathWithOvalInRect:
        CGRectMake(cx + eyeDX - 2.4*s, eyeY - eyeH/2, 4.8*s, eyeH)] CGPath]];
    [gEyeL setFillColor:[col CGColor]];
    [gEyeR setFillColor:[col CGColor]];
    [gEyeL setOpacity:(float)(1 - smile)];
    [gEyeR setOpacity:(float)(1 - smile)];

    UIBezierPath *nose = [UIBezierPath bezierPath];
    [nose moveToPoint:CGPointMake(cx, cy - 3*s)];
    [nose addLineToPoint:CGPointMake(cx, cy + 5*s)];
    [nose addLineToPoint:CGPointMake(cx + 3.5*s, cy + 5*s)];
    [gNose setPath:[nose CGPath]];
    [gNose setLineWidth:(2.6 * s + 0.5) * pLineWidth];
    [gNose setStrokeColor:[col CGColor]];
    [gNose setOpacity:(float)(1 - smile)];

    UIBezierPath *mouth = [UIBezierPath bezierPath];
    CGFloat mw = 10 * s, my = cy + 11 * s;
    [mouth moveToPoint:CGPointMake(cx - mw, my - 3*s*smile)];
    [mouth addQuadCurveToPoint:CGPointMake(cx + mw, my - 3*s*smile)
                   controlPoint:CGPointMake(cx, my + (2 + 9*smile)*s)];
    [gMouth setPath:[mouth CGPath]];
    [gMouth setLineWidth:(2.8 * s + 0.5) * pLineWidth];
    [gMouth setStrokeColor:[col CGColor]];
    [gMouth setOpacity:(float)(1 - smile * 0.85)];

    UIBezierPath *check = [UIBezierPath bezierPath];
    [check moveToPoint:CGPointMake(cx - 13*s, cy + 1*s)];
    [check addLineToPoint:CGPointMake(cx - 4*s, cy + 10*s)];
    [check addLineToPoint:CGPointMake(cx + 14*s, cy - 11*s)];
    [gCheck setPath:[check CGPath]];
    [gCheck setLineWidth:(4.2 * s + 0.8) * pLineWidth];
    [gCheck setStrokeColor:[ZC(0.2, 0.82, 0.4, 1) CGColor]];
    double draw = smile < 0.25 ? 0 : (smile - 0.25) / 0.55;
    if (draw > 1) draw = 1;
    [gCheck setStrokeEnd:draw];
    [gCheck setOpacity:smile > 0.2 ? 1 : 0];

    if (gState == 1 && pScanLine) {
        double ph = (t - gStart) * pScanSpeed;
        double yy = cy + sin(ph * 3.14159265) * half * 0.85;
        [gScan setFrame:CGRectMake(cx - half, yy, half * 2, 2)];
        [gScan setBackgroundColor:ZC(0.35, 0.9, 0.5, 1)];
        [gScan setAlpha:0.35 + 0.3 * cos(ph * 3.14159265)];
    } else {
        [gScan setAlpha:0];
    }
}

static void ZUpdate(void) {
    if (!gWindow) return;
    gTick++;
    if (gTick % 8 == 1) {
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
    }
    double t = ZNow();
    if (!pEnabled) gState = 0;
    else if (gLocked && gState == 0) { gState = 1; gStart = t; }
    else if (gState == 1 && !gLocked) {
        if (pCelebration) { gState = 2; gCelebrate = 0; gStart = t; ZHaptic(); }
        else gState = 0;
    }

    double ms = pMorphSize;
    double targetW = 90 * ms, targetH = 34 * ms, smile = 0;
    BOOL idleVisible = !pLockOnly && pEnabled && !gLocked && gState == 0;
    if (gState == 1) { targetW = 168 * ms; targetH = 76 * ms; }
    if (gState == 2) {
        gCelebrate += (1.0 / 30.0) / pCelebDur;
        double c = gCelebrate;
        smile = c < 0.5 ? c * 2 : 1;
        if (c < 0.55) { targetW = 190 * ms; targetH = 92 * ms; }
        if (c >= 1) gState = 0;
    }
    BOOL settledSmall = gW < 96 * ms && gH < 38 * ms;
    if (gState == 0 && settledSmall && !idleVisible) { [gWindow setHidden:YES]; return; }
    [gWindow setHidden:NO];

    double dt = 1.0 / 30.0;
    double k = 190 * pMorphSpeed * pMorphSpeed;
    double damp = 24 - 14 * pBounce;   // more bounce = less damping
    gVW += ((targetW - gW) * k - gVW * damp) * dt;
    gVH += ((targetH - gH) * k - gVH * damp) * dt;
    gW += gVW * dt; gH += gVH * dt;
    if (gW < 50) gW = 50; if (gH < 24) gH = 24;

    CGRect scr = [[UIScreen mainScreen] bounds];
    CGFloat winW = 300, winH = 170;
    [gWindow setFrame:CGRectMake(scr.size.width/2 - winW/2, pPosY, winW, winH)];
    [gPill setFrame:CGRectMake(winW/2 - gW/2, 6, gW, gH)];
    CGFloat corner = pCorner < gH/2 ? pCorner : gH/2;
    [[gPill layer] setCornerRadius:corner];
    [gPill setBackgroundColor:ZC(0, 0, 0, pPillAlpha)];

    double blink = 0;
    if (pBlink && gState == 1) {
        double cyc = t - gStart;
        double ph = cyc - (int)(cyc / 3.4) * 3.4;
        if (ph > 3.25) blink = sin((ph - 3.25) / 0.15 * 3.14159265);
        if (blink < 0) blink = 0;
    }
    ZDrawFace(t, smile, blink);
    [gPill setAlpha:(gState == 0 && !idleVisible) ? 0.0 : 1.0];
}

@interface ZFaceTicker : NSObject
- (void)tick:(id)t;
@end
@implementation ZFaceTicker
- (void)tick:(id)t { @try { ZUpdate(); } @catch (id e) {} }
@end

static CAShapeLayer *ZShape(id parent, BOOL round) {
    CAShapeLayer *l = [CAShapeLayer layer];
    [l setFillColor:[[UIColor clearColor] CGColor]];
    if (round) {
        [l setLineCap:[NSString stringWithUTF8String:"round"]];
        [l setLineJoin:[NSString stringWithUTF8String:"round"]];
    }
    [parent addSublayer:l];
    return l;
}

static void ZCreateInner(void);
static void ZCreate(void *ctx) { (void)ctx; @try { ZCreateInner(); } @catch (id e) { gWindow = nil; } }
static void ZCreateInner(void) {
    if (gWindow) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[UIWindow alloc] initWithFrame:CGRectMake(screen.size.width/2 - 150, 10, 300, 170)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:100000.0];
    @try { [gWindow _setSecure:YES]; } @catch (id e) {}
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:NO];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [gWindow setRootViewController:vc];

    gPill = [[UIView alloc] initWithFrame:CGRectMake(105, 6, 90, 34)];
    [gPill setBackgroundColor:[UIColor blackColor]];
    [gPill setUserInteractionEnabled:NO];
    [[gPill layer] setMasksToBounds:YES];
    [[gPill layer] setShadowColor:[[UIColor blackColor] CGColor]];
    [[gPill layer] setShadowOpacity:0.35];
    [[gPill layer] setShadowRadius:14];
    [[gPill layer] setShadowOffset:CGSizeMake(0, 4)];
    [[vc view] addSubview:gPill];

    gBrackets = ZShape([gPill layer], YES);
    gEyeL = ZShape([gPill layer], NO);
    gEyeR = ZShape([gPill layer], NO);
    gNose = ZShape([gPill layer], YES);
    gMouth = ZShape([gPill layer], YES);
    gCheck = ZShape([gPill layer], YES);
    [gCheck setStrokeEnd:0];

    gScan = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 2)];
    [gScan setBackgroundColor:ZC(0.35, 0.9, 0.5, 1)];
    [gScan setUserInteractionEnabled:NO];
    [[gScan layer] setCornerRadius:1];
    [gPill addSubview:gScan];

    [gWindow setHidden:YES];
    static ZFaceTicker *ticker = nil;
    ticker = [[ZFaceTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:1.0/30.0 target:ticker selector:sel_registerName("tick:") userInfo:nil repeats:YES];
}

__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zface/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
