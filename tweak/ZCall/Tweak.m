void *memcpy(void *, const void *, unsigned long);
// ZCall 1.0 — Dynamic Island call animations by taym (ZTR)
// Strict Apple/iOS call design: incoming island expands with avatar,
// name, red decline + green accept; ongoing compact green handset +
// live timer + waveform; tap/long-press expands to call controls;
// ended morphs shut. Spring morph physics, drawn vector handset,
// ringing pulse + shake, haptics, deep live Settings.
// Call detection is best-effort private API (CallKit CXCallObserver +
// CoreTelephony notifications, all guarded). Test mode in Settings
// previews the full sequence. Answering stays in the system call UI
// unless the private answer/disconnect symbols resolve on device.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <time.h>
#include <string.h>
#include <stdio.h>
#include <math.h>
#include <sys/time.h>
#include <dlfcn.h>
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
#define NULL ((void*)0)
typedef struct objc_class *Class;
typedef struct objc_selector *SEL;
SEL sel_registerName(const char *str);
Class objc_getClass(const char *name);
id objc_msgSend(id self, SEL op, ...);
double sin(double);
double cos(double);
void *dlopen(const char *, int);
void *dlsym(void *, const char *);
typedef long time_t;
struct timeval { long tv_sec; long tv_usec; };
int gettimeofday(struct timeval *, void *);
int snprintf(char *, unsigned long, const char *, ...);
unsigned long strlen(const char *);

@interface NSObject { Class isa; }
+ (id)alloc;
- (id)init;
- (BOOL)respondsToSelector:(SEL)s;
@end
@interface NSString : NSObject
+ (id)stringWithUTF8String:(const char *)s;
- (const char *)UTF8String;
@end
@interface NSNumber : NSObject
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
- (void)setCornerRadius:(CGFloat)r;
- (void)setMasksToBounds:(BOOL)m;
- (void)setBorderWidth:(CGFloat)w;
- (void)setBorderColor:(void *)c;
- (void)addSublayer:(id)l;
- (void)setPath:(void *)p;
- (void)setStrokeColor:(void *)c;
- (void)setFillColor:(void *)c;
- (void)setLineWidth:(CGFloat)w;
- (void)setLineJoin:(id)c;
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
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)addCurveToPoint:(CGPoint)p controlPoint1:(CGPoint)c1 controlPoint2:(CGPoint)c2;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
- (void)closePath;
- (void *)CGPath;
@end
@interface UIView : NSObject
- (id)initWithFrame:(CGRect)f;
- (void)setFrame:(CGRect)f;
- (void)setBackgroundColor:(id)c;
- (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h;
- (void)setAlpha:(CGFloat)a;
- (CGFloat)alpha;
- (void)addSubview:(id)v;
- (void)addGestureRecognizer:(id)g;
- (id)layer;
- (id)hitTest:(CGPoint)p withEvent:(id)e;
@end
@interface UILabel : UIView
- (void)setText:(id)t;
- (void)setTextColor:(id)c;
- (void)setFont:(id)f;
- (void)setTextAlignment:(NSInteger)a;
- (void)setAdjustsFontSizeToFitWidth:(BOOL)a;
- (void)setMinimumScaleFactor:(CGFloat)f;
@end
@interface UIFont : NSObject
+ (id)systemFontOfSize:(CGFloat)s weight:(CGFloat)w;
+ (id)monospacedDigitSystemFontOfSize:(CGFloat)s weight:(CGFloat)w;
@end
@interface UIGestureRecognizer : NSObject
- (id)initWithTarget:(id)t action:(SEL)a;
@end
@interface UITapGestureRecognizer : UIGestureRecognizer
@end
@interface UILongPressGestureRecognizer : UIGestureRecognizer
- (void)setMinimumPressDuration:(double)d;
- (NSInteger)state;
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
void CFNotificationCenterAddObserver(const void *center, const void *observer, CFNotificationCallback callback, CFStringRef name, const void *object, NSInteger suspensionBehavior);
extern void *_dispatch_main_q;
typedef void (*dispatch_function_t)(void *);
long long dispatch_time(long long when, long long delta);
void dispatch_after_f(long long when, void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
#define RTLD_NOW 2
static CFStringRef ZIStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences ----
static BOOL pEnabled = YES, pTest = NO, pPulse = YES, pShake = YES;
static BOOL pTimer = YES, pWave = YES, pHaptics = YES, pLockScreen = YES;
static int pAvatarColor = 2, pAccent = 1;
static double pWidth = 1.0, pHeight = 36, pPosY = 11, pRadius = 28;
static double pSpeed = 1.0, pBounce = 1.0, pPulseAmt = 1.0, pAutoCollapse = 8;
static double ZClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static double ZPrefNum(const char *key, double def) {
    CFStringRef d = ZIStr("com.ztr.zcall"), k = ZIStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    double r = def;
    if (v) { r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v); }
    CFRelease(k); CFRelease(d);
    return r;
}
static BOOL gTestWasOn = NO;
static void ZStartTest(void);
static void ZLoadPrefs(void) {
    pEnabled = ZPrefNum("enabled", 1) != 0;
    pTest = ZPrefNum("testCall", 0) != 0;
    pWidth = ZClamp(ZPrefNum("islandWidth", 1.0), 0.75, 1.15);
    pHeight = ZClamp(ZPrefNum("islandHeight", 36), 30, 46);
    pPosY = ZClamp(ZPrefNum("positionY", 11), 0, 60);
    pRadius = ZClamp(ZPrefNum("cornerRadius", 28), 12, 44);
    pSpeed = ZClamp(ZPrefNum("morphSpeed", 1.0), 0.5, 2.0);
    pBounce = ZClamp(ZPrefNum("springBounce", 1.0), 0.4, 2.0);
    pPulse = ZPrefNum("ringingPulse", 1) != 0;
    pPulseAmt = ZClamp(ZPrefNum("pulseIntensity", 1.0), 0.3, 2.0);
    pShake = ZPrefNum("shake", 1) != 0;
    pTimer = ZPrefNum("showTimer", 1) != 0;
    pWave = ZPrefNum("showWaveform", 1) != 0;
    pAvatarColor = (int)ZClamp(ZPrefNum("avatarColor", 2), 0, 5);
    pAccent = (int)ZClamp(ZPrefNum("accentColor", 1), 0, 4);
    pAutoCollapse = ZClamp(ZPrefNum("autoCollapse", 8), 3, 30);
    pHaptics = ZPrefNum("haptics", 1) != 0;
    pLockScreen = ZPrefNum("showOnLockScreen", 1) != 0;
    if (pTest && !gTestWasOn) ZStartTest();
    gTestWasOn = pTest;
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

// ---- state ----
// 0 hidden, 1 incoming, 2 ongoing compact, 3 ongoing expanded, 4 ended
static int gState = 0;
static UIWindow *gWindow = nil;
static UIView *gIsland = nil, *gAvatar = nil, *gRing1 = nil, *gRing2 = nil;
static UILabel *gInitials = nil, *gName = nil, *gSub = nil, *gTimerLbl = nil;
static UIView *gBtnDecline = nil, *gBtnAccept = nil, *gBtnMute = nil, *gBtnSpeaker = nil, *gBtnEnd = nil;
static CAShapeLayer *gHandCompact = nil;
static UIView *gWave[5];
static UILabel *gMuteLbl = nil, *gSpeakerLbl = nil;
static double gW = 126, gH = 36, gVW = 0, gVH = 0;
static double gStateAt = 0, gConnectedAt = 0, gExpandAt = 0;
static BOOL gMuted = NO, gSpeaker = NO, gIsTest = NO;
static char gCaller[96] = "Unknown";
static void *gCTCall = NULL;   // current CTCallRef if resolved

static double ZNow(void) {
    struct timeval tv; gettimeofday(&tv, 0);
    return tv.tv_sec + tv.tv_usec / 1000000.0;
}
static id ZC(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static id ZPalette(int i) {
    switch (i) {
        case 1: return ZC(0.2, 0.82, 0.4, 1);
        case 2: return ZC(0.25, 0.55, 1, 1);
        case 3: return ZC(1, 0.3, 0.28, 1);
        case 4: return ZC(1, 0.8, 0.25, 1);
        case 5: return ZC(0.75, 0.45, 1, 1);
        default: return [UIColor whiteColor];
    }
}
static void ZHaptic(int style) {
    if (!pHaptics) return;
    @try {
        Class c = objc_getClass("UIImpactFeedbackGenerator");
        if (!c) return;
        id gen = objc_msgSend(objc_msgSend((id)c, sel_registerName("alloc")),
                              sel_registerName("initWithStyle:"), (NSInteger)style);
        objc_msgSend(gen, sel_registerName("impactOccurred"));
    } @catch (id e) {}
}

// drawn telephone handset in a size x size box at origin, rotated if flip
static void ZDrawHandset(CAShapeLayer *layer, CGFloat x, CGFloat y, CGFloat s, BOOL flip, id color) {
    // classic handset silhouette, unit box 24
    double u = s / 24.0;
    UIBezierPath *p = [UIBezierPath bezierPath];
    // points (x,y) in 24-box, handset diagonal
    struct { double x, y; } pts[10] = {
        {5.5,3.5},{8.5,3.5},{10,8},{8,10.5},{10.5,14},{14,16.5},
        {16.5,14.5},{21,16},{21,19.5},{18,20.5}
    };
    // build with curves through a simplified outline
    double cx = x + s/2, cy = y + s/2;
    #define PX(v) (cx + ((v)-12)*u)
    #define PY(v) (cy + ((flip ? 24-(v) : (v))-12)*u)
    [p moveToPoint:CGPointMake(PX(6.6), PY(3.2))];
    [p addCurveToPoint:CGPointMake(PX(9.4), PY(8.2)) controlPoint1:CGPointMake(PX(8.6), PY(3.6)) controlPoint2:CGPointMake(PX(9.8), PY(6.2))];
    [p addCurveToPoint:CGPointMake(PX(8.2), PY(10.6)) controlPoint1:CGPointMake(PX(8.8), PY(9.4)) controlPoint2:CGPointMake(PX(8.4), PY(10.0))];
    [p addCurveToPoint:CGPointMake(PX(13.4), PY(15.8)) controlPoint1:CGPointMake(PX(9.6), PY(12.8)) controlPoint2:CGPointMake(PX(11.4), PY(14.6))];
    [p addCurveToPoint:CGPointMake(PX(15.8), PY(14.6)) controlPoint1:CGPointMake(PX(14.2), PY(15.4)) controlPoint2:CGPointMake(PX(15.0), PY(15.0))];
    [p addCurveToPoint:CGPointMake(PX(20.8), PY(17.4)) controlPoint1:CGPointMake(PX(17.8), PY(15.6)) controlPoint2:CGPointMake(PX(19.8), PY(16.2))];
    [p addCurveToPoint:CGPointMake(PX(17.6), PY(20.8)) controlPoint1:CGPointMake(PX(20.6), PY(19.6)) controlPoint2:CGPointMake(PX(19.2), PY(20.8))];
    [p addCurveToPoint:CGPointMake(PX(5.2), PY(9.2)) controlPoint1:CGPointMake(PX(12.4), PY(19.4)) controlPoint2:CGPointMake(PX(6.6), PY(14.6))];
    [p addCurveToPoint:CGPointMake(PX(6.6), PY(3.2)) controlPoint1:CGPointMake(PX(4.2), PY(6.6)) controlPoint2:CGPointMake(PX(4.8), PY(3.8))];
    [p closePath];
    (void)pts;
    [layer setPath:[p CGPath]];
    [layer setFillColor:[color CGColor]];
    #undef PX
    #undef PY
}

static void ZSetState(int s) {
    gState = s;
    gStateAt = ZNow();
    if (s == 2 && gConnectedAt == 0) gConnectedAt = ZNow();
    if (s == 3) gExpandAt = ZNow();
    if (s == 0) { gConnectedAt = 0; gMuted = NO; gSpeaker = NO; gIsTest = NO; }
}
static void ZStartTest(void) {
    if (!gWindow) return;
    snprintf(gCaller, sizeof(gCaller), "taym");
    gIsTest = YES;
    gConnectedAt = 0;
    ZSetState(1);
    ZHaptic(2);
}

// private call actions, only if symbols resolve; never fake success
static BOOL ZCallAction(const char *sym) {
    @try {
        void *h = dlopen("/System/Library/Frameworks/CoreTelephony.framework/CoreTelephony", RTLD_NOW);
        if (!h || !gCTCall) return NO;
        void (*fn)(void *) = (void (*)(void *))dlsym(h, sym);
        if (!fn) return NO;
        fn(gCTCall);
        return YES;
    } @catch (id e) { return NO; }
}

@interface ZCallWindow : UIWindow
@end
@implementation ZCallWindow
- (id)hitTest:(CGPoint)p withEvent:(id)e {
    CGFloat pad = 24;
    if (gState != 0 && p.x >= pad && p.x <= pad + gW && p.y >= pad && p.y <= pad + gH)
        return [super hitTest:p withEvent:e];
    return nil;
}
@end

@interface ZCallHandler : NSObject
- (void)tapIsland:(id)g;
- (void)longPress:(id)g;
- (void)tapDecline:(id)g;
- (void)tapAccept:(id)g;
- (void)tapMute:(id)g;
- (void)tapSpeaker:(id)g;
- (void)tapEnd:(id)g;
- (void)tick:(id)t;
@end
@implementation ZCallHandler
- (void)tapIsland:(id)g {
    ZHaptic(1);
    if (gState == 2) ZSetState(3);
    else if (gState == 3) ZSetState(2);
    else if (gState == 1) {
        // open Phone app (guarded private launch)
        @try {
            id app = [UIApplication sharedApplication];
            if ([app respondsToSelector:sel_registerName("launchApplicationWithIdentifier:suspended:")])
                objc_msgSend(app, sel_registerName("launchApplicationWithIdentifier:suspended:"),
                             [NSString stringWithUTF8String:"com.apple.mobilephone"], NO);
        } @catch (id e) {}
    }
}
- (void)longPress:(id)g {
    if ([g state] != 1) return;
    ZHaptic(2);
    if (gState == 2) ZSetState(3);
    else if (gState == 3) ZSetState(2);
}
- (void)tapDecline:(id)g {
    ZHaptic(2);
    BOOL real = ZCallAction("CTCallDisconnect");
    (void)real;
    ZSetState(4);
}
- (void)tapAccept:(id)g {
    ZHaptic(2);
    BOOL real = ZCallAction("CTCallAnswer");
    if (real || gIsTest) { gConnectedAt = ZNow(); ZSetState(2); }
    else {
        // could not answer from here: open Phone app, system UI answers
        [self tapIsland:g];
    }
}
- (void)tapMute:(id)g { ZHaptic(1); gMuted = !gMuted; gExpandAt = ZNow(); }
- (void)tapSpeaker:(id)g { ZHaptic(1); gSpeaker = !gSpeaker; gExpandAt = ZNow(); }
- (void)tapEnd:(id)g {
    ZHaptic(2);
    ZCallAction("CTCallDisconnect");
    ZSetState(4);
}
- (void)tick:(id)t { @try { extern void ZUpdate(void); ZUpdate(); } @catch (id e) {} }
@end

// CXCallObserver delegate (runtime, guarded)
@interface ZCallDelegate : NSObject
- (void)callObserver:(id)observer didUpdateCall:(id)call;
@end
@implementation ZCallDelegate
- (void)callObserver:(id)observer didUpdateCall:(id)call {
    @try {
        BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
        BOOL ended = [call respondsToSelector:sel_registerName("hasEnded")] && bfn(call, sel_registerName("hasEnded"));
        BOOL connected = [call respondsToSelector:sel_registerName("hasConnected")] && bfn(call, sel_registerName("hasConnected"));
        BOOL outgoing = [call respondsToSelector:sel_registerName("isOutgoing")] && bfn(call, sel_registerName("isOutgoing"));
        if (ended) { if (gState != 0) ZSetState(4); }
        else if (connected) { if (gState != 3) { if (!gConnectedAt) gConnectedAt = ZNow(); ZSetState(2); } }
        else if (!outgoing) { if (gState == 0) { snprintf(gCaller, sizeof(gCaller), "Incoming call"); ZSetState(1); ZHaptic(2); } }
        else { if (gState == 0) { snprintf(gCaller, sizeof(gCaller), "Calling"); ZSetState(1); } }
    } @catch (id e) {}
}
@end

static void ZCTCallback(const void *center, void *observer, CFStringRef name, const void *object, const void *userInfo) {
    (void)center;(void)observer;(void)name;(void)object;(void)userInfo;
    // best-effort: read current calls + caller address
    @try {
        void *h = dlopen("/System/Library/Frameworks/CoreTelephony.framework/CoreTelephony", RTLD_NOW);
        if (!h) return;
        void *(*getCenter)(void) = (void *(*)(void))dlsym(h, "CTTelephonyCenterGetDefault");
        void *(*copyCalls)(void *) = (void *(*)(void *))dlsym(h, "CTTelephonyCenterCopyCurrentCalls");
        if (!getCenter || !copyCalls) return;
        void *calls = copyCalls(getCenter());
        if (!calls) { if (gState != 0 && !gIsTest) ZSetState(4); gCTCall = NULL; return; }
        // CFArrayGetCount / GetValueAtIndex via CoreFoundation dlsym
        void *cf = dlopen("/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation", RTLD_NOW);
        long (*countFn)(void *) = cf ? (long (*)(void *))dlsym(cf, "CFArrayGetCount") : 0;
        void *(*atFn)(void *, long) = cf ? (void *(*)(void *, long))dlsym(cf, "CFArrayGetValueAtIndex") : 0;
        if (countFn && atFn && countFn(calls) > 0) {
            gCTCall = atFn(calls, 0);
            void *(*copyAddr)(void *, void *) = (void *(*)(void *, void *))dlsym(h, "CTCallCopyAddress");
            if (copyAddr) {
                void *addr = copyAddr(NULL, gCTCall);
                if (addr) {
                    const char *s = [(__bridge NSString *)addr UTF8String];
                    if (s && s[0]) snprintf(gCaller, sizeof(gCaller), "%s", s);
                }
            }
            if (gState == 0) { ZSetState(1); ZHaptic(2); }
        }
    } @catch (id e) {}
}

static void ZLayoutButton(UIView *btn, CAShapeLayer *hand, CGFloat cx, CGFloat cy, CGFloat d, BOOL flip, id bg) {
    [btn setFrame:CGRectMake(cx - d/2, cy - d/2, d, d)];
    [[btn layer] setCornerRadius:d/2];
    [btn setBackgroundColor:bg];
    if (hand) ZDrawHandset(hand, d*0.26, d*0.26, d*0.48, flip, [UIColor whiteColor]);
}
static CAShapeLayer *gHandDecline = nil, *gHandAccept = nil, *gHandEnd = nil;
static CAShapeLayer *gMicIcon = nil, *gSpkIcon = nil;

void ZUpdate(void) {
    if (!gWindow) return;
    double t = ZNow();
    if (!pEnabled) { [gWindow setHidden:YES]; return; }
    // test sequence: incoming 4s -> ongoing -> expanded at +7 -> ended at +13
    if (gIsTest) {
        double el = t - gStateAt;
        if (gState == 1 && el > 4) { gConnectedAt = t; ZSetState(2); }
        else if (gState == 2 && el > 3) ZSetState(3);
        else if (gState == 3 && el > 6) ZSetState(4);
    }
    if (gState == 4 && t - gStateAt > 1.8) ZSetState(0);
    if (gState == 3 && !gIsTest && t - gExpandAt > pAutoCollapse) ZSetState(2);
    if (gState == 0 && gW < 140 && gH < 44) { [gWindow setHidden:YES]; return; }
    [gWindow setHidden:NO];

    CGRect scr = [[UIScreen mainScreen] bounds];
    double fullW = (scr.size.width - 24 > 360 ? 360 : scr.size.width - 24) * pWidth;
    double targetW = 126, targetH = pHeight;
    if (gState == 1) { targetW = fullW; targetH = 96; }
    else if (gState == 2) { targetW = 196 * pWidth; targetH = pHeight; }
    else if (gState == 3) { targetW = fullW; targetH = 144; }
    else if (gState == 4) { targetW = 210 * pWidth; targetH = pHeight + 8; }

    double dt = 1.0 / 30.0;
    double k = 180 * pSpeed * pSpeed;
    double damp = 2 * 0.68 / pBounce * 13.5 * pSpeed;
    gVW += ((targetW - gW) * k - gVW * damp) * dt;
    gVH += ((targetH - gH) * k - gVH * damp) * dt;
    gW += gVW * dt; gH += gVH * dt;
    if (gW < 90) gW = 90; if (gH < 28) gH = 28;

    double shakeX = 0;
    if (gState == 1 && pShake) {
        double ph = t - gStateAt;
        double burst = ph - (int)(ph / 2.2) * 2.2;
        if (burst < 0.55) shakeX = sin(burst * 55) * 2.2 * (1 - burst / 0.55);
    }
    CGFloat pad = 24;
    [gWindow setFrame:CGRectMake(scr.size.width/2 - gW/2 - pad + shakeX, pPosY - pad,
                                 gW + pad*2, gH + pad*2)];
    [gWindow setWindowLevel:pLockScreen ? 100000.0 : 2600.0];
    @try { [gWindow _setSecure:pLockScreen]; } @catch (id e) {}
    [gIsland setFrame:CGRectMake(pad, pad, gW, gH)];
    CGFloat radius = pRadius < gH/2 ? pRadius : gH/2;
    if (gH > 70 && radius < 30) radius = 30;
    [[gIsland layer] setCornerRadius:radius];

    double expand = ZClamp((gH - pHeight) / 60.0, 0, 1);
    BOOL incoming = gState == 1, compact = gState == 2, expanded = gState == 3, ended = gState == 4;

    // avatar + pulse rings
    CGFloat avD = 54;
    CGFloat avX = 16, avY = gH/2 - avD/2;
    if (expanded) { avY = 16; }
    [gAvatar setFrame:CGRectMake(avX, avY, avD, avD)];
    [[gAvatar layer] setCornerRadius:avD/2];
    [gAvatar setBackgroundColor:ZPalette(pAvatarColor)];
    [gAvatar setAlpha:(incoming || expanded) ? expand : 0];
    [gInitials setFrame:CGRectMake(avX, avY, avD, avD)];
    [gInitials setAlpha:[gAvatar alpha]];
    char ini[3] = {0,0,0};
    if (gCaller[0]) { ini[0] = gCaller[0]; if (ini[0] >= 'a' && ini[0] <= 'z') ini[0] -= 32; }
    else ini[0] = '?';
    [gInitials setText:[NSString stringWithUTF8String:ini]];
    for (int i = 0; i < 2; i++) {
        UIView *ring = i == 0 ? gRing1 : gRing2;
        double ph = (t * 0.8 * pPulseAmt + i * 0.5);
        ph = ph - (int)ph;
        CGFloat rd = avD + ph * 34;
        [ring setFrame:CGRectMake(avX + avD/2 - rd/2, avY + avD/2 - rd/2, rd, rd)];
        [[ring layer] setCornerRadius:rd/2];
        [[ring layer] setBorderColor:[ZC(1,1,1,0.5) CGColor]];
        [ring setAlpha:(incoming && pPulse) ? (1 - ph) * 0.55 : 0];
    }

    // name + subtitle
    CGFloat nameX = avX + avD + 12;
    [gName setFrame:CGRectMake(nameX, expanded ? 22 : gH/2 - 24, gW - nameX - 130, 28)];
    [gName setText:[NSString stringWithUTF8String:ended ? "Call ended" : gCaller]];
    [gName setAlpha:(incoming || expanded || ended) ? 1 : 0];
    if (ended) [gName setFrame:CGRectMake(16, 0, gW - 32, gH)];
    [gName setTextAlignment:ended ? 1 : 0];

    int secs = gConnectedAt ? (int)(t - gConnectedAt) : 0;
    char tbuf[32];
    snprintf(tbuf, sizeof(tbuf), "%d:%02d", secs / 60, secs % 60);
    [gSub setFrame:CGRectMake(nameX, expanded ? 50 : gH/2 + 2, gW - nameX - 130, 22)];
    [gSub setText:[NSString stringWithUTF8String:incoming ? "mobile" : (pTimer ? tbuf : "ongoing")]];
    [gSub setAlpha:(incoming || expanded) ? expand : 0];

    // incoming buttons
    CGFloat bd = 52;
    ZLayoutButton(gBtnDecline, gHandDecline, gW - 118, gH/2, bd, YES, ZC(1, 0.23, 0.19, 1));
    ZLayoutButton(gBtnAccept, gHandAccept, gW - 44, gH/2, bd, NO, ZC(0.2, 0.82, 0.4, 1));
    double pulse = incoming && pPulse ? 1 + 0.05 * sin(t * 6) * pPulseAmt : 1;
    [gBtnAccept setAlpha:incoming ? expand : 0];
    [gBtnDecline setAlpha:incoming ? expand : 0];
    if (incoming) {
        CGRect f = CGRectMake(gW - 44 - bd*pulse/2, gH/2 - bd*pulse/2, bd*pulse, bd*pulse);
        [gBtnAccept setFrame:f];
        [[gBtnAccept layer] setCornerRadius:bd*pulse/2];
        ZDrawHandset(gHandAccept, bd*pulse*0.26, bd*pulse*0.26, bd*pulse*0.48, NO, [UIColor whiteColor]);
    }
    [gBtnAccept setUserInteractionEnabled:incoming];
    [gBtnDecline setUserInteractionEnabled:incoming];

    // compact ongoing: green handset + timer + waveform
    ZDrawHandset(gHandCompact, 14, gH/2 - 11, 22, NO, ZPalette(pAccent));
    [gHandCompact setOpacity:compact ? 1 : 0];
    [gTimerLbl setFrame:CGRectMake(42, 0, 70, gH)];
    [gTimerLbl setText:[NSString stringWithUTF8String:pTimer ? tbuf : ""]];
    [gTimerLbl setAlpha:compact ? 1 : 0];
    for (int i = 0; i < 5; i++) {
        double bh = 5 + 11 * (0.5 + 0.5 * sin(t * (7 + i * 1.9) + i * 1.4));
        if (gMuted) bh = 4;
        CGFloat bx = gW - 58 + i * 10;
        [gWave[i] setFrame:CGRectMake(bx, gH/2 - bh/2, 4, bh)];
        [[gWave[i] layer] setCornerRadius:2];
        [gWave[i] setBackgroundColor:gMuted ? ZC(1,0.4,0.35,1) : ZPalette(pAccent)];
        [gWave[i] setAlpha:(compact && pWave) ? 1 : 0];
    }

    // expanded controls: mute / speaker / end
    CGFloat cd = 56, cy = gH - 44;
    ZLayoutButton(gBtnMute, NULL, gW/2 - 86, cy, cd, NO, gMuted ? [UIColor whiteColor] : ZC(1,1,1,0.18));
    ZLayoutButton(gBtnSpeaker, NULL, gW/2, cy, cd, NO, gSpeaker ? [UIColor whiteColor] : ZC(1,1,1,0.18));
    ZLayoutButton(gBtnEnd, gHandEnd, gW/2 + 86, cy, cd, YES, ZC(1, 0.23, 0.19, 1));
    // mic icon: rounded rect + arc; speaker: triangle + waves (simple shapes)
    {
        UIBezierPath *mic = [UIBezierPath bezierPath];
        CGFloat mx = cd/2, my = cd/2;
        [mic moveToPoint:CGPointMake(mx - 5, my - 11)];
        [mic addQuadCurveToPoint:CGPointMake(mx + 5, my - 11) controlPoint:CGPointMake(mx, my - 15)];
        [mic addLineToPoint:CGPointMake(mx + 5, my + 2)];
        [mic addQuadCurveToPoint:CGPointMake(mx - 5, my + 2) controlPoint:CGPointMake(mx, my + 7)];
        [mic closePath];
        [gMicIcon setPath:[mic CGPath]];
        [gMicIcon setFillColor:[(gMuted ? ZC(0,0,0,1) : [UIColor whiteColor]) CGColor]];
        UIBezierPath *spk = [UIBezierPath bezierPath];
        [spk moveToPoint:CGPointMake(mx - 11, my - 4)];
        [spk addLineToPoint:CGPointMake(mx - 5, my - 4)];
        [spk addLineToPoint:CGPointMake(mx + 3, my - 11)];
        [spk addLineToPoint:CGPointMake(mx + 3, my + 11)];
        [spk addLineToPoint:CGPointMake(mx - 5, my + 4)];
        [spk addLineToPoint:CGPointMake(mx - 11, my + 4)];
        [spk closePath];
        [gSpkIcon setPath:[spk CGPath]];
        [gSpkIcon setFillColor:[(gSpeaker ? ZC(0,0,0,1) : [UIColor whiteColor]) CGColor]];
    }
    [gBtnMute setAlpha:expanded ? expand : 0];
    [gBtnSpeaker setAlpha:expanded ? expand : 0];
    [gBtnEnd setAlpha:expanded ? expand : 0];
    [gBtnMute setUserInteractionEnabled:expanded];
    [gBtnSpeaker setUserInteractionEnabled:expanded];
    [gBtnEnd setUserInteractionEnabled:expanded];
    [gMuteLbl setFrame:CGRectMake(gW/2 - 86 - 40, cy + 30, 80, 18)];
    [gMuteLbl setText:[NSString stringWithUTF8String:gMuted ? "unmute" : "mute"]];
    [gMuteLbl setAlpha:expanded ? expand : 0];
    [gSpeakerLbl setFrame:CGRectMake(gW/2 - 40, cy + 30, 80, 18)];
    [gSpeakerLbl setText:[NSString stringWithUTF8String:"speaker"]];
    [gSpeakerLbl setAlpha:expanded ? expand : 0];
}

static UIView *ZMakeButton(id handler, SEL action, int handKind) {
    UIView *b = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 52, 52)];
    [[b layer] setMasksToBounds:YES];
    [b setAlpha:0];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:handler action:action];
    [b addGestureRecognizer:tap];
    if (handKind) {
        CAShapeLayer *hand = [CAShapeLayer layer];
        [[b layer] addSublayer:hand];
        if (handKind == 1) gHandDecline = hand;
        else if (handKind == 2) gHandAccept = hand;
        else gHandEnd = hand;
    }
    [gIsland addSubview:b];
    return b;
}

static void ZCreateInner(void);
static void ZCreate(void *ctx) { (void)ctx; @try { ZCreateInner(); } @catch (id e) { gWindow = nil; } }
static void ZCreateInner(void) {
    if (gWindow) return;
    ZLoadPrefs();
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[ZCallWindow alloc] initWithFrame:CGRectMake(screen.size.width/2 - 90, 0, 180, 90)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:2600.0];
    [gWindow setBackgroundColor:[UIColor clearColor]];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [gWindow setRootViewController:vc];

    gIsland = [[UIView alloc] initWithFrame:CGRectMake(24, 24, 126, 36)];
    [gIsland setBackgroundColor:ZC(0,0,0,0.97)];
    [[gIsland layer] setMasksToBounds:YES];
    [[gIsland layer] setBorderWidth:1];
    [[gIsland layer] setBorderColor:[ZC(1,1,1,0.14) CGColor]];
    [[gIsland layer] setShadowColor:[[UIColor blackColor] CGColor]];
    [[gIsland layer] setShadowOpacity:0.45];
    [[gIsland layer] setShadowRadius:18];
    [[gIsland layer] setShadowOffset:CGSizeMake(0, 6)];
    [[vc view] addSubview:gIsland];

    static ZCallHandler *handler = nil;
    handler = [[ZCallHandler alloc] init];
    [gIsland addGestureRecognizer:[[UITapGestureRecognizer alloc]
        initWithTarget:handler action:sel_registerName("tapIsland:")]];
    UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc]
        initWithTarget:handler action:sel_registerName("longPress:")];
    [lp setMinimumPressDuration:0.45];
    [gIsland addGestureRecognizer:lp];

    gRing1 = [[UIView alloc] initWithFrame:CGRectMake(0,0,54,54)];
    gRing2 = [[UIView alloc] initWithFrame:CGRectMake(0,0,54,54)];
    for (int i = 0; i < 2; i++) {
        UIView *r = i == 0 ? gRing1 : gRing2;
        [[r layer] setBorderWidth:2];
        [r setUserInteractionEnabled:NO];
        [r setAlpha:0];
        [gIsland addSubview:r];
    }
    gAvatar = [[UIView alloc] initWithFrame:CGRectMake(16, 21, 54, 54)];
    [gAvatar setUserInteractionEnabled:NO];
    [gAvatar setAlpha:0];
    [gIsland addSubview:gAvatar];
    gInitials = [[UILabel alloc] initWithFrame:CGRectMake(16, 21, 54, 54)];
    [gInitials setTextAlignment:1];
    [gInitials setTextColor:[UIColor whiteColor]];
    [gInitials setFont:[UIFont systemFontOfSize:24 weight:0.6]];
    [gInitials setUserInteractionEnabled:NO];
    [gInitials setAlpha:0];
    [gIsland addSubview:gInitials];

    gName = [[UILabel alloc] initWithFrame:CGRectMake(82, 24, 120, 28)];
    [gName setTextColor:[UIColor whiteColor]];
    [gName setFont:[UIFont systemFontOfSize:20 weight:0.6]];
    [gName setAdjustsFontSizeToFitWidth:YES];
    [gName setMinimumScaleFactor:0.6];
    [gName setUserInteractionEnabled:NO];
    [gName setAlpha:0];
    [gIsland addSubview:gName];
    gSub = [[UILabel alloc] initWithFrame:CGRectMake(82, 52, 120, 22)];
    [gSub setTextColor:ZC(1,1,1,0.6)];
    [gSub setFont:[UIFont systemFontOfSize:15 weight:0.4]];
    [gSub setUserInteractionEnabled:NO];
    [gSub setAlpha:0];
    [gIsland addSubview:gSub];
    gTimerLbl = [[UILabel alloc] initWithFrame:CGRectMake(42, 0, 70, 36)];
    [gTimerLbl setTextColor:ZPalette(1)];
    [gTimerLbl setFont:[UIFont monospacedDigitSystemFontOfSize:16 weight:0.6]];
    [gTimerLbl setUserInteractionEnabled:NO];
    [gTimerLbl setAlpha:0];
    [gIsland addSubview:gTimerLbl];

    gHandCompact = [CAShapeLayer layer];
    [gHandCompact setOpacity:0];
    [[gIsland layer] addSublayer:gHandCompact];
    for (int i = 0; i < 5; i++) {
        gWave[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,4,8)];
        [gWave[i] setUserInteractionEnabled:NO];
        [gWave[i] setAlpha:0];
        [gIsland addSubview:gWave[i]];
    }

    gBtnDecline = ZMakeButton(handler, sel_registerName("tapDecline:"), 1);
    gBtnAccept = ZMakeButton(handler, sel_registerName("tapAccept:"), 2);
    gBtnMute = ZMakeButton(handler, sel_registerName("tapMute:"), 0);
    gBtnSpeaker = ZMakeButton(handler, sel_registerName("tapSpeaker:"), 0);
    gBtnEnd = ZMakeButton(handler, sel_registerName("tapEnd:"), 3);
    gMicIcon = [CAShapeLayer layer];
    [[gBtnMute layer] addSublayer:gMicIcon];
    gSpkIcon = [CAShapeLayer layer];
    [[gBtnSpeaker layer] addSublayer:gSpkIcon];

    gMuteLbl = [[UILabel alloc] initWithFrame:CGRectMake(0,0,80,18)];
    [gMuteLbl setTextAlignment:1];
    [gMuteLbl setTextColor:ZC(1,1,1,0.7)];
    [gMuteLbl setFont:[UIFont systemFontOfSize:12 weight:0.4]];
    [gMuteLbl setUserInteractionEnabled:NO];
    [gMuteLbl setAlpha:0];
    [gIsland addSubview:gMuteLbl];
    gSpeakerLbl = [[UILabel alloc] initWithFrame:CGRectMake(0,0,80,18)];
    [gSpeakerLbl setTextAlignment:1];
    [gSpeakerLbl setTextColor:ZC(1,1,1,0.7)];
    [gSpeakerLbl setFont:[UIFont systemFontOfSize:12 weight:0.4]];
    [gSpeakerLbl setUserInteractionEnabled:NO];
    [gSpeakerLbl setAlpha:0];
    [gIsland addSubview:gSpeakerLbl];

    [gWindow setHidden:YES];
    [NSTimer scheduledTimerWithTimeInterval:1.0/30.0 target:handler
        selector:sel_registerName("tick:") userInfo:nil repeats:YES];

    // call detection: CXCallObserver (guarded)
    @try {
        dlopen("/System/Library/Frameworks/CallKit.framework/CallKit", RTLD_NOW);
        Class c = objc_getClass("CXCallObserver");
        if (c) {
            static id observer = nil;
            static ZCallDelegate *delegate = nil;
            observer = [[c alloc] init];
            delegate = [[ZCallDelegate alloc] init];
            if ([observer respondsToSelector:sel_registerName("setDelegate:queue:")])
                objc_msgSend(observer, sel_registerName("setDelegate:queue:"), delegate, (id)nil);
        }
    } @catch (id e) {}
    // CoreTelephony notifications (guarded)
    @try {
        void *h = dlopen("/System/Library/Frameworks/CoreTelephony.framework/CoreTelephony", RTLD_NOW);
        if (h) {
            void *(*getCenter)(void) = (void *(*)(void))dlsym(h, "CTTelephonyCenterGetDefault");
            void (*addObs)(void *, void *, CFNotificationCallback, CFStringRef, void *, int) =
                (void (*)(void *, void *, CFNotificationCallback, CFStringRef, void *, int))
                dlsym(h, "CTTelephonyCenterAddObserver");
            if (getCenter && addObs) {
                void *center = getCenter();
                const char *names[2] = {"kCTCallIdentificationChangeNotification",
                                        "kCTCallStatusChangeNotification"};
                for (int i = 0; i < 2; i++) {
                    CFStringRef n = ZIStr(names[i]);
                    addObs(center, NULL, ZCTCallback, n, NULL, 4);
                    CFRelease(n);
                }
            }
        }
    } @catch (id e) {}
    if (pTest) ZStartTest();
}

__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    gTestWasOn = pTest;
    CFStringRef n = ZIStr("com.ztr.zcall/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
