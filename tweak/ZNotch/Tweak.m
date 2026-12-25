// ZNotch 4.0.0 — free fake-notch tweak by taym (ZTR)
// SpringBoard only. Real Apple notch proportions (209x30 default,
// attached to the top edge, continuous bottom corners) scaled for
// home-button iPhones (6s Plus):
//   detailed camera lens (glass rings, blue tint, reflection highlight)
//   speaker slit with mesh dots, time / date / battery inside the notch
//   charging bolt, mini music equalizer, activity dot
//   tap to morph-expand into a clock / battery / music card (spring,
//   vector transport controls), long-press for Settings shortcut
// Deep live Settings customization. All glyphs vector-drawn, no emoji.
// 4.0: 10x real — top-edge merge fillets, ultra lens (aperture, glass
// arc, dual glints), 11-dot speaker mesh, 6-bar EQ, swipe down/up,
// timer in the expanded card + compact countdown, lockscreen option,
// black-level match, card radius, haptic style, dual-layer shadow,
// 10-substep spring, 52 Settings.
// 3.1 fixes (device feedback): STRICT hit-test (exact notch/card rect
// only, tap point verified in the handler), NO breathing/pulsing at
// idle (activity dot static, EQ only while music plays), NO random
// expand (charging card only on a stable unplug->plug edge, 90s
// cooldown), fullscreen fade (status-bar-hidden polling: games /
// YouTube fullscreen fade the notch out, portrait fades it back).
// SAFETY: window is only ever notch-sized (+ small shadow padding,
// grows to card size only while expanded) and hit-tests ONLY the
// notch/card, so touches elsewhere always pass through. Never
// full-screen. No
// SpringBoard launch hook; overlay created 6s after load, guarded.
// Plain Objective-C, no Logos: builds with Theos, GitHub Actions, or
// plain clang + ld64.lld against .tbd stubs (no iOS SDK needed).

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <math.h>
#include <time.h>
#include <stdio.h>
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
typedef long time_t;
struct tm { int tm_sec, tm_min, tm_hour, tm_mday, tm_mon, tm_year, tm_wday, tm_yday, tm_isdst; long tm_gmtoff; const char *tm_zone; };
struct timeval { long tv_sec; long tv_usec; };
int gettimeofday(struct timeval *, void *);
time_t time(time_t *);
struct tm *localtime(const time_t *);
int snprintf(char *, unsigned long, const char *, ...);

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
- (BOOL)boolValue;
- (double)doubleValue;
@end
@interface NSDictionary : NSObject
- (id)objectForKey:(id)k;
@end
@interface NSURL : NSObject
+ (id)URLWithString:(id)s;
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
- (void)setCornerCurve:(id)c;
- (void)setMasksToBounds:(BOOL)m;
- (void)addSublayer:(id)l;
- (void)setPath:(void *)p;
- (void)setStrokeColor:(void *)c;
- (void)setFillColor:(void *)c;
- (void)setLineWidth:(CGFloat)w;
- (void)setLineCap:(id)c;
- (void)setLineJoin:(id)c;
- (void)setOpacity:(float)o;
- (void)setBorderWidth:(CGFloat)w;
- (void)setBorderColor:(void *)c;
- (void)setShadowColor:(void *)c;
- (void)setShadowOpacity:(float)o;
- (void)setShadowRadius:(CGFloat)r;
- (void)setShadowOffset:(CGSize)s;
- (void)setShadowPath:(void *)p;
@end
@interface CAShapeLayer : CALayer
@end
@interface UIBezierPath : NSObject
+ (id)bezierPath;
+ (id)bezierPathWithRoundedRect:(CGRect)r cornerRadius:(CGFloat)cr;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
- (void)addCurveToPoint:(CGPoint)p controlPoint1:(CGPoint)c1 controlPoint2:(CGPoint)c2;
- (void)appendPath:(id)p;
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
@interface UIGestureRecognizer : NSObject
- (id)initWithTarget:(id)t action:(SEL)a;
- (CGPoint)locationInView:(id)v;
- (NSInteger)state;
@end
@interface UITapGestureRecognizer : UIGestureRecognizer
@end
@interface UILongPressGestureRecognizer : UIGestureRecognizer
- (void)setMinimumPressDuration:(double)d;
@end
@interface UISwipeGestureRecognizer : UIGestureRecognizer
- (void)setDirection:(NSUInteger)d;
@end
@interface UIApplication : NSObject
+ (id)sharedApplication;
- (id)keyWindow;
- (void)openURL:(id)url options:(id)opts completionHandler:(id)handler;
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
void dispatch_async_f(void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZNStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences (deep Settings, live-applied, clamped) ----
// Old 2.0 keys (width/height/radius/opacity/notchColor/camera/
// cameraSize/speaker/speakerWidth/showTime/showBattery/clock24h/
// timeSize/hideLandscape) keep working.
static BOOL pEnabled = YES, pCamera = YES, pLensReflect = YES;
static BOOL pSpeaker = YES, pSpeakerMesh = YES, p24h = YES;
static BOOL pBolt = YES, pEQ = YES, pDot = YES, pChargeAlert = YES;
static BOOL pTapExpand = YES, pShadow = YES, pHaptic = YES, pHideLandscape = YES;
static BOOL pFadeFullscreen = YES;
static BOOL pSwipe = YES, pTimer = YES, pLockShow = YES, pEdgeBlend = YES;
static double pBlackLevel = 0, pCardRadius = 36, pTextWeight = 0.4;
static double pDotSize = 6;
static long pHapticStyle = 1, pEQBarCount = 6;
static double pWidth = 209, pHeight = 30, pRadius = 20, pOpacity = 1;
static double pCameraSize = 12, pSpeakerWidth = 44, pTimeSize = 13;
static double pExpandW = 330, pExpandH = 118, pExpandDur = 5;
static double pMorphSpeed = 1.0, pBounce = 0.5, pShadowStrength = 0.35;
static long pColor = 0;       // 0 Black 1 Graphite 2 Midnight 3 Deep Green 4 Deep Red
static long pAccent = 1;      // 0 White 1 Green 2 Blue 3 Gold 4 Red
static long pLeft = 0;        // 0 Time 1 Date 2 Battery 3 None
static long pRight = 0;       // 0 Battery 1 Date 2 Time 3 None
static long pDateFmt = 0;     // 0 Fri 25 Dec, 1 25/12, 2 Dec 25
static long pLongPress = 0;   // 0 Settings, 1 Expand, 2 Nothing

static double ZClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static double ZAbs(double v) { return v < 0 ? -v : v; }
static CFTypeRef ZNPref(const char *key) {
    CFStringRef d = ZNStr("com.ztr.znotch");
    CFStringRef k = ZNStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d);
    return v;
}
static BOOL ZNPrefBool(const char *key, BOOL def) {
    CFTypeRef v = ZNPref(key);
    if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZNPrefNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZNPref(key);
    if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZClamp(r, lo, hi);
}
static BOOL ZNHasPref(const char *key) {
    CFTypeRef v = ZNPref(key);
    if (v) CFRelease(v);
    return v != 0;
}
static void ZNLoadPrefs(void) {
    pEnabled       = ZNPrefBool("enabled", YES);
    pCamera        = ZNPrefBool("camera", YES);
    pLensReflect   = ZNPrefBool("lensReflection", YES);
    pSpeaker       = ZNPrefBool("speaker", YES);
    pSpeakerMesh   = ZNPrefBool("speakerMesh", YES);
    p24h           = ZNPrefBool("clock24h", YES);
    pBolt          = ZNPrefBool("chargingBolt", YES);
    pEQ            = ZNPrefBool("musicEQ", YES);
    pDot           = ZNPrefBool("activityDot", YES);
    pChargeAlert   = ZNPrefBool("chargingAlert", YES);
    pTapExpand     = ZNPrefBool("tapToExpand", YES);
    pShadow        = ZNPrefBool("shadow", YES);
    pHaptic        = ZNPrefBool("haptic", YES);
    pHideLandscape = ZNPrefBool("hideLandscape", YES);
    pFadeFullscreen = ZNPrefBool("fadeFullscreen", YES);
    pSwipe         = ZNPrefBool("swipeGestures", YES);
    pTimer         = ZNPrefBool("timerCard", YES);
    pLockShow      = ZNPrefBool("lockscreenShow", YES);
    pEdgeBlend     = ZNPrefBool("edgeBlend", YES);
    pBlackLevel    = ZNPrefNum("blackLevel", 0, 0, 1);
    pCardRadius    = ZNPrefNum("cardRadius", 36, 16, 48);
    pTextWeight    = ZNPrefNum("textWeight", 0.4, 0, 0.8);
    pDotSize       = ZNPrefNum("dotSize", 6, 3, 10);
    pHapticStyle   = (long)ZNPrefNum("hapticStyle", 1, 0, 2);
    pEQBarCount    = (long)ZNPrefNum("eqBars", 6, 3, 6);
    pWidth         = ZNPrefNum("width", 209, 120, 340);
    pHeight        = ZNPrefNum("height", 30, 20, 56);
    pRadius        = ZNPrefNum("radius", 20, 0, 32);
    pOpacity       = ZNPrefNum("opacity", 1, 0.4, 1);
    pCameraSize    = ZNPrefNum("cameraSize", 12, 7, 20);
    pSpeakerWidth  = ZNPrefNum("speakerWidth", 44, 20, 80);
    pTimeSize      = ZNPrefNum("timeSize", 13, 10, 18);
    pExpandW       = ZNPrefNum("expandWidth", 330, 260, 400);
    pExpandH       = ZNPrefNum("expandHeight", 118, 84, 170);
    pExpandDur     = ZNPrefNum("expandDuration", 5, 2, 15);
    pMorphSpeed    = ZNPrefNum("morphSpeed", 1.0, 0.5, 2.0);
    pBounce        = ZNPrefNum("springBounce", 0.5, 0, 1);
    pShadowStrength= ZNPrefNum("shadowStrength", 0.35, 0, 0.8);
    pColor         = (long)ZNPrefNum("notchColor", 0, 0, 4);
    pAccent        = (long)ZNPrefNum("accentColor", 1, 0, 4);
    pDateFmt       = (long)ZNPrefNum("dateFormat", 0, 0, 2);
    pLongPress     = (long)ZNPrefNum("longPressAction", 0, 0, 2);
    // left/right content, falling back to 2.0 showTime/showBattery
    if (ZNHasPref("leftContent")) pLeft = (long)ZNPrefNum("leftContent", 0, 0, 3);
    else pLeft = ZNPrefBool("showTime", YES) ? 0 : 3;
    if (ZNHasPref("rightContent")) pRight = (long)ZNPrefNum("rightContent", 0, 0, 3);
    else if (ZNHasPref("showBattery")) pRight = ZNPrefBool("showBattery", NO) ? 0 : 3;
    else pRight = 0;
}

// ---- state ----
static UIWindow *gWindow = nil;
static UIView *gRoot = nil, *gNotch = nil;
static CAShapeLayer *gShape = nil, *gBolt = nil, *gNote = nil;
static CAShapeLayer *gShadow2 = nil, *gEdgeLine = nil, *gLensArc = nil;
static CAShapeLayer *gTimerRing = nil;
static CAShapeLayer *gPrev = nil, *gPlay = nil, *gNext = nil;
static UIView *gCamOuter = nil, *gCamRing = nil, *gCamLens = nil, *gCamGlint = nil, *gCamTint = nil;
static UIView *gCamAperture = nil, *gCamGlint2 = nil;
static UIView *gSpeakerSlit = nil;
static UIView *gMesh[11] = {0,0,0,0,0,0,0,0,0,0,0};
static UIView *gDot = nil;
static UIView *gBars[6] = {0,0,0,0,0,0};
static UIView *gArt = nil, *gBattTrack = nil, *gBattFill = nil;
static UIView *gProgTrack = nil, *gProgFill = nil;
static UILabel *gLeft = nil, *gRight = nil;
static UILabel *gSub = nil, *gTitle = nil, *gBattPct = nil;
static UILabel *gTimerLabel = nil;
static double gW = 209, gH = 30, gVW = 0, gVH = 0;
static double gPad = 10;                 // small shadow padding only
static double gExpandUntil = 0, gAlertUntil = 0;
static int gTick = 0, gLastSec = -1;
static BOOL gPlaying = NO, gMusicSession = NO;
static BOOL gCharging = NO, gWasCharging = NO, gBattInit = NO;
static int gUnplugTicks = 0;             // stable-unplugged sample count
static double gLastChargeAlert = -1000;  // charging-card cooldown
static double gFade = 1;                 // fullscreen fade alpha
static BOOL gSBHidden = NO;              // status bar hidden (fullscreen)
static float gBattLevel = -1;
static NSInteger gBattState = 0;
static char gMusicTitle[128] = "";
static char gMusicArtist[128] = "";
static double gElapsed = 0, gDuration = 0;
static double gTimerEnd = 0, gTimerTotal = 0; // 0 = no timer
static BOOL gLocked = NO, gTimerDone = NO;

static double ZNNow(void) {
    struct timeval tv; gettimeofday(&tv, 0);
    return tv.tv_sec + tv.tv_usec / 1000000.0;
}
static id ZNC(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static id ZNNotchColor(void) {
    switch (pColor) {
        case 1: return ZNC(0.08, 0.08, 0.10, pOpacity);
        case 2: return ZNC(0.02, 0.10, 0.20, pOpacity);
        case 3: return ZNC(0.05, 0.16, 0.08, pOpacity);
        case 4: return ZNC(0.16, 0.05, 0.05, pOpacity);
        default: { double bl = pBlackLevel * 0.09; return ZNC(bl, bl, bl * 1.05, pOpacity); }
    }
}
static id ZNAccent(void) {
    switch (pAccent) {
        case 1: return ZNC(0.2, 0.82, 0.4, 1);
        case 2: return ZNC(0.25, 0.55, 1, 1);
        case 3: return ZNC(1, 0.8, 0.25, 1);
        case 4: return ZNC(1, 0.3, 0.28, 1);
        default: return [UIColor whiteColor];
    }
}
static double ZNSmooth(double x) { x = ZClamp(x, 0, 1); return x * x * (3 - 2 * x); }
static void ZNHaptic(void) {
    if (!pHaptic) return;
    @try {
        Class c = objc_getClass("UIImpactFeedbackGenerator");
        if (!c) return;
        id gen = objc_msgSend(objc_msgSend((id)c, sel_registerName("alloc")),
                              sel_registerName("initWithStyle:"), (NSInteger)pHapticStyle);
        if (gen) objc_msgSend(gen, sel_registerName("impactOccurred"));
    } @catch (id e) {}
}

// ---- now playing (runtime lookup, guarded) ----
static id ZNMediaController(void) {
    Class c = objc_getClass("SBMediaController");
    if (!c) return nil;
    return objc_msgSend((id)c, sel_registerName("sharedInstance"));
}
static void ZNCopyInfo(id info, const char *key, const char *alt, char *dst, unsigned long cap) {
    id v = [info objectForKey:[NSString stringWithUTF8String:key]];
    if (!v && alt) v = [info objectForKey:[NSString stringWithUTF8String:alt]];
    if (v && [v respondsToSelector:sel_registerName("UTF8String")]) {
        const char *s = [(NSString *)v UTF8String];
        if (s && s[0]) snprintf(dst, cap, "%s", s);
    }
}
static double ZNInfoNum(id info, const char *key) {
    id v = [info objectForKey:[NSString stringWithUTF8String:key]];
    return v ? [(NSNumber *)v doubleValue] : 0;
}
static void ZNReadMusic(void) {
    gPlaying = NO;
    @try {
        id mc = ZNMediaController();
        if (!mc) { gMusicSession = NO; return; }
        BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
        if ([mc respondsToSelector:sel_registerName("isPlaying")])
            gPlaying = bfn(mc, sel_registerName("isPlaying"));
        else if ([mc respondsToSelector:sel_registerName("_isPlaying")])
            gPlaying = bfn(mc, sel_registerName("_isPlaying"));
        gMusicSession = NO;
        if ([mc respondsToSelector:sel_registerName("nowPlayingInfo")]) {
            id info = objc_msgSend(mc, sel_registerName("nowPlayingInfo"));
            if (info) {
                ZNCopyInfo(info, "kMRMediaRemoteNowPlayingInfoTitle", "title",
                           gMusicTitle, sizeof(gMusicTitle));
                ZNCopyInfo(info, "kMRMediaRemoteNowPlayingInfoArtist", "artist",
                           gMusicArtist, sizeof(gMusicArtist));
                double dur = ZNInfoNum(info, "kMRMediaRemoteNowPlayingInfoDuration");
                double ela = ZNInfoNum(info, "kMRMediaRemoteNowPlayingInfoElapsedTime");
                if (dur > 0) { gDuration = dur; gElapsed = ela; }
                gMusicSession = gMusicTitle[0] != 0;
            }
        }
    } @catch (id e) {}
}
static void ZNMediaAction(int which) { // 0 prev, 1 play/pause, 2 next
    @try {
        id mc = ZNMediaController();
        if (!mc) return;
        if (which == 1) {
            if ([mc respondsToSelector:sel_registerName("togglePlayPause")])
                objc_msgSend(mc, sel_registerName("togglePlayPause"));
            else if (gPlaying && [mc respondsToSelector:sel_registerName("pause")])
                objc_msgSend(mc, sel_registerName("pause"));
            else if (!gPlaying && [mc respondsToSelector:sel_registerName("play")])
                objc_msgSend(mc, sel_registerName("play"));
        } else if ([mc respondsToSelector:sel_registerName("changeTrack:")]) {
            void (*fn)(id, SEL, NSInteger) = (void (*)(id, SEL, NSInteger))objc_msgSend;
            fn(mc, sel_registerName("changeTrack:"), which == 2 ? 1 : -1);
        }
    } @catch (id e) {}
    gTick = 14;
}

// ---- vector glyphs (no emoji) ----
static void ZNDrawBolt(CAShapeLayer *layer, CGRect r, id color, double alpha) {
    CGFloat cx = r.origin.x + r.size.width / 2, cy = r.origin.y + r.size.height / 2;
    CGFloat s = r.size.height / 24.0;
    UIBezierPath *p = [UIBezierPath bezierPath];
    [p moveToPoint:CGPointMake(cx + 2.5 * s, cy - 10 * s)];
    [p addLineToPoint:CGPointMake(cx - 5 * s, cy + 1.5 * s)];
    [p addLineToPoint:CGPointMake(cx - 0.5 * s, cy + 1.5 * s)];
    [p addLineToPoint:CGPointMake(cx - 2.5 * s, cy + 10 * s)];
    [p addLineToPoint:CGPointMake(cx + 5 * s, cy - 1.5 * s)];
    [p addLineToPoint:CGPointMake(cx + 0.5 * s, cy - 1.5 * s)];
    [p closePath];
    [layer setPath:[p CGPath]];
    [layer setFillColor:[color CGColor]];
    [layer setStrokeColor:[[UIColor clearColor] CGColor]];
    [layer setOpacity:(float)alpha];
}
static void ZNDrawNote(CAShapeLayer *layer, CGRect r, id color, double alpha) {
    CGFloat cx = r.origin.x + r.size.width / 2, cy = r.origin.y + r.size.height / 2;
    CGFloat s = r.size.height / 24.0;
    UIBezierPath *p = [UIBezierPath bezierPath];
    [p moveToPoint:CGPointMake(cx - 6 * s, cy + 3 * s)];
    [p addQuadCurveToPoint:CGPointMake(cx + 1.5 * s, cy + 3 * s)
              controlPoint:CGPointMake(cx - 2 * s, cy - 0.5 * s)];
    [p addLineToPoint:CGPointMake(cx + 1.5 * s, cy - 8 * s)];
    [p addQuadCurveToPoint:CGPointMake(cx + 7 * s, cy - 4 * s)
              controlPoint:CGPointMake(cx + 6 * s, cy - 8.5 * s)];
    [p addQuadCurveToPoint:CGPointMake(cx + 1.5 * s, cy - 0.5 * s)
              controlPoint:CGPointMake(cx + 4.5 * s, cy - 2.5 * s)];
    [p addLineToPoint:CGPointMake(cx + 1.5 * s, cy + 6 * s)];
    [p addQuadCurveToPoint:CGPointMake(cx - 6.5 * s, cy + 8.5 * s)
              controlPoint:CGPointMake(cx - 2 * s, cy + 9.5 * s)];
    [p addQuadCurveToPoint:CGPointMake(cx - 6 * s, cy + 3 * s)
              controlPoint:CGPointMake(cx - 8 * s, cy + 6 * s)];
    [p closePath];
    [layer setPath:[p CGPath]];
    [layer setFillColor:[color CGColor]];
    [layer setStrokeColor:[[UIColor clearColor] CGColor]];
    [layer setOpacity:(float)alpha];
}
// kind 0 prev, 1 play, 2 pause, 3 next
static void ZNDrawControl(CAShapeLayer *layer, int kind, CGPoint c, CGFloat s, double alpha) {
    UIBezierPath *p = [UIBezierPath bezierPath];
    if (kind == 1) {
        [p moveToPoint:CGPointMake(c.x - 6 * s, c.y - 9 * s)];
        [p addLineToPoint:CGPointMake(c.x + 9 * s, c.y)];
        [p addLineToPoint:CGPointMake(c.x - 6 * s, c.y + 9 * s)];
        [p closePath];
    } else if (kind == 2) {
        [p appendPath:[UIBezierPath bezierPathWithRoundedRect:
            CGRectMake(c.x - 8 * s, c.y - 9 * s, 5.5 * s, 18 * s) cornerRadius:1.8 * s]];
        [p appendPath:[UIBezierPath bezierPathWithRoundedRect:
            CGRectMake(c.x + 2.5 * s, c.y - 9 * s, 5.5 * s, 18 * s) cornerRadius:1.8 * s]];
    } else {
        CGFloat d = (kind == 3) ? 1 : -1;
        [p appendPath:[UIBezierPath bezierPathWithRoundedRect:
            CGRectMake(c.x + d * 8 * s - (d < 0 ? 3 * s : 0), c.y - 8 * s, 3 * s, 16 * s)
            cornerRadius:1.2 * s]];
        [p moveToPoint:CGPointMake(c.x + d * 6 * s, c.y)];
        [p addLineToPoint:CGPointMake(c.x - d * 8 * s, c.y - 8 * s)];
        [p addLineToPoint:CGPointMake(c.x - d * 8 * s, c.y + 8 * s)];
        [p closePath];
    }
    [layer setPath:[p CGPath]];
    [layer setFillColor:[[UIColor whiteColor] CGColor]];
    [layer setStrokeColor:[[UIColor clearColor] CGColor]];
    [layer setOpacity:(float)alpha];
}
// Notch shape: square top (attached to screen edge), continuous
// (squircle-ish cubic) bottom corners.
static UIBezierPath *ZNNotchPath(CGFloat w, CGFloat h, CGFloat r) {
    if (r > h) r = h;
    if (r > w / 2) r = w / 2;
    CGFloat c = r * 0.62; // control offset approximating continuous curve
    // top-edge merge: tiny outward fillets so the notch melts into the
    // screen bezel like real hardware (compact only, fades on expand)
    CGFloat flare = pEdgeBlend ? 7.0 * ZClamp(1.0 - (h - pHeight) / 40.0, 0, 1) : 0;
    UIBezierPath *p = [UIBezierPath bezierPath];
    [p moveToPoint:CGPointMake(-flare, 0)];
    [p addLineToPoint:CGPointMake(w + flare, 0)];
    if (flare > 0.1)
        [p addCurveToPoint:CGPointMake(w, flare * 1.4)
             controlPoint1:CGPointMake(w + flare * 0.25, flare * 0.1)
             controlPoint2:CGPointMake(w, flare * 0.55)];
    [p addLineToPoint:CGPointMake(w, h - r)];
    [p addCurveToPoint:CGPointMake(w - r, h)
         controlPoint1:CGPointMake(w, h - r + c)
         controlPoint2:CGPointMake(w - r + c, h)];
    [p addLineToPoint:CGPointMake(r, h)];
    [p addCurveToPoint:CGPointMake(0, h - r)
         controlPoint1:CGPointMake(r - c, h)
         controlPoint2:CGPointMake(0, h - r + c)];
    if (flare > 0.1) {
        [p addLineToPoint:CGPointMake(0, flare * 1.4)];
        [p addCurveToPoint:CGPointMake(-flare, 0)
             controlPoint1:CGPointMake(0, flare * 0.55)
             controlPoint2:CGPointMake(-flare * 0.25, flare * 0.1)];
    }
    [p closePath];
    return p;
}

// ---- text helpers ----
static void ZNTimeStr(char *buf, unsigned long cap, struct tm *lt) {
    if (p24h) snprintf(buf, cap, "%02d:%02d", lt->tm_hour, lt->tm_min);
    else snprintf(buf, cap, "%d:%02d", lt->tm_hour % 12 ? lt->tm_hour % 12 : 12, lt->tm_min);
}
static void ZNDateStr(char *buf, unsigned long cap, struct tm *lt, BOOL full) {
    static const char *days[] = {"Sun","Mon","Tue","Wed","Thu","Fri","Sat"};
    static const char *daysF[] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
    static const char *mons[] = {"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"};
    int wd = lt->tm_wday < 0 ? 0 : (lt->tm_wday > 6 ? 6 : lt->tm_wday);
    int mo = lt->tm_mon < 0 ? 0 : (lt->tm_mon > 11 ? 11 : lt->tm_mon);
    if (full) snprintf(buf, cap, "%s, %s %d", daysF[wd], mons[mo], lt->tm_mday);
    else if (pDateFmt == 1) snprintf(buf, cap, "%d/%02d", lt->tm_mday, mo + 1);
    else if (pDateFmt == 2) snprintf(buf, cap, "%s %d", mons[mo], lt->tm_mday);
    else snprintf(buf, cap, "%s %d %s", days[wd], lt->tm_mday, mons[mo]);
}

// Fullscreen detection: status bar hidden in games / fullscreen video.
// Guarded private + public selectors, polled (never hooked).
static BOOL ZNBoolSel(id obj, const char *sel) {
    if (!obj) return NO;
    SEL s = sel_registerName(sel);
    if (![obj respondsToSelector:s]) return NO;
    BOOL (*fn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
    return fn(obj, s);
}
static BOOL ZNStatusBarHidden(void) {
    @try {
        Class c = objc_getClass("SBStatusBarManager");
        if (c && [c respondsToSelector:sel_registerName("sharedInstance")]) {
            id mgr = objc_msgSend((id)c, sel_registerName("sharedInstance"));
            if (ZNBoolSel(mgr, "statusBarHidden")) return YES;
            if (ZNBoolSel(mgr, "isStatusBarHidden")) return YES;
            if (ZNBoolSel(mgr, "_statusBarHidden")) return YES;
        }
        id app = [UIApplication sharedApplication];
        if (ZNBoolSel(app, "statusBarHidden")) return YES;
        if (ZNBoolSel(app, "isStatusBarHidden")) return YES;
    } @catch (id e) {}
    return NO;
}

static BOOL ZNIsLocked(void) {
    @try {
        Class c = objc_getClass("SBLockScreenManager");
        if (c && [c respondsToSelector:sel_registerName("sharedInstance")]) {
            id mgr = objc_msgSend((id)c, sel_registerName("sharedInstance"));
            if (ZNBoolSel(mgr, "isUILocked")) return YES;
            if (ZNBoolSel(mgr, "isLockScreenVisible")) return YES;
        }
    } @catch (id e) {}
    return NO;
}

// ---- main update (30 Hz, layout skipped when settled + idle) ----
static void ZNUpdate(void) {
    if (!gWindow) return;
    gTick++;
    double now = ZNNow();
    double dt = 1.0 / 30.0;
    if (gTick % 15 == 1) ZNReadMusic();
    if (gPlaying && gDuration > 0 && gElapsed < gDuration) gElapsed += dt;

    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    gBattLevel = [dev batteryLevel];
    gBattState = [dev batteryState];
    gCharging = (gBattState == 2 || gBattState == 3);
    if (!gBattInit) { gBattInit = YES; gWasCharging = gCharging; }
    // Charging card ONLY on a real plug-in edge: unplugged stable for
    // >=1s first, 90s cooldown, never while user-expanded. Battery
    // state flapping can no longer expand the notch randomly.
    BOOL plugEdge = gCharging && !gWasCharging && gUnplugTicks >= 30;
    if (gBattState == 1) gUnplugTicks++; else gUnplugTicks = 0;
    if (pChargeAlert && plugEdge && now - gLastChargeAlert > 90 &&
        now >= gExpandUntil) {
        gAlertUntil = now + 4; gExpandUntil = 0; gTimerDone = NO;
        gLastChargeAlert = now;
    }
    gWasCharging = gCharging;

    if (gTick % 15 == 1) { gSBHidden = ZNStatusBarHidden(); gLocked = ZNIsLocked(); }
    // timer finished: one expand alert (user-started only, never random)
    if (gTimerEnd > 0 && now >= gTimerEnd) {
        gTimerEnd = 0; gTimerTotal = 0; gTimerDone = YES;
        gAlertUntil = now + 4; ZNHaptic();
    }
    CGRect scr = [[UIScreen mainScreen] bounds];
    BOOL landscape = scr.size.width > scr.size.height;
    if (!pEnabled) { [gWindow setHidden:YES]; return; }
    // Fullscreen fade: games / YouTube fullscreen (status bar hidden)
    // and landscape fade out; portrait with status bar fades back in.
    double fadeTarget = ((landscape && pHideLandscape) ||
                         (pFadeFullscreen && gSBHidden) ||
                         (!pLockShow && gLocked)) ? 0 : 1;
    if (fadeTarget == 0) { gExpandUntil = 0; gAlertUntil = 0; }
    if (gFade < fadeTarget) gFade = ZClamp(gFade + dt * 5, 0, fadeTarget);
    else if (gFade > fadeTarget) gFade = ZClamp(gFade - dt * 5, fadeTarget, 1);
    [gWindow setAlpha:gFade];
    if (gFade < 0.02) { [gWindow setHidden:YES]; return; }
    [gWindow setHidden:NO];

    BOOL alert = now < gAlertUntil;
    BOOL expanded = alert || now < gExpandUntil;
    BOOL expMusic = expanded && !alert && (gPlaying || gMusicSession);
    double maxW = scr.size.width - 16;
    double targetW = expanded ? ZClamp(pExpandW, 260, maxW) : ZClamp(pWidth, 120, maxW);
    double targetH = expanded ? pExpandH : pHeight;

    // spring morph with overshoot (substepped)
    double k = 200 * pMorphSpeed * pMorphSpeed;
    double damp = (27 - 17 * pBounce) * pMorphSpeed;
    for (int i = 0; i < 10; i++) {
        double h = dt / 10;
        gVW += ((targetW - gW) * k - gVW * damp) * h;
        gVH += ((targetH - gH) * k - gVH * damp) * h;
        gW += gVW * h; gH += gVH * h;
    }
    gW = ZClamp(gW, 90, maxW + 14);
    gH = ZClamp(gH, 18, 184);
    if (ZAbs(targetW - gW) < 0.15 && ZAbs(gVW) < 2) { gW = targetW; gVW = 0; }
    if (ZAbs(targetH - gH) < 0.15 && ZAbs(gVH) < 2) { gH = targetH; gVH = 0; }

    time_t tnow = time(0);
    struct tm *lt = localtime(&tnow);
    BOOL settled = (gW == targetW && gH == targetH);
    // battery-friendly: idle + settled + no music -> relayout 1x/sec only
    if (settled && !expanded && !gPlaying && gTimerEnd == 0 && gFade == fadeTarget && lt->tm_sec == gLastSec) return;
    gLastSec = lt->tm_sec;

    double expandP = ZNSmooth((gH - pHeight) / ZClamp(pExpandH - pHeight, 20, 200));
    double compactA = 1 - expandP;
    double cardA = expanded ? expandP : expandP * 0.0;
    if (!expanded && expandP > 0.02) cardA = expandP; // fade out while collapsing

    // window: notch/card-sized + shadow pad, top-centre attached
    double winW = gW + gPad * 2, winH = gH + gPad;
    [gWindow setFrame:CGRectMake(scr.size.width / 2 - gW / 2 - gPad, -gPad, winW, winH + gPad)];
    [gRoot setFrame:CGRectMake(0, 0, winW, winH + gPad)];
    [gNotch setFrame:CGRectMake(gPad, gPad, gW, gH)];

    double radius = pRadius + (pCardRadius - pRadius) * expandP;
    UIBezierPath *path = ZNNotchPath(gW, gH, radius);
    [gShape setFrame:CGRectMake(0, 0, gW, gH)];
    [gShape setPath:[path CGPath]];
    [gShape setFillColor:[ZNNotchColor() CGColor]];
    if (pShadow) {
        [gShape setShadowColor:[[UIColor blackColor] CGColor]];
        [gShape setShadowOpacity:(float)(pShadowStrength * (0.55 + 0.45 * expandP))];
        [gShape setShadowRadius:6 + 8 * expandP];
        [gShape setShadowOffset:CGSizeMake(0, 3 + 3 * expandP)];
        [gShape setShadowPath:[path CGPath]];
    } else {
        [gShape setShadowOpacity:0];
    }
    // second, wider ambient shadow layer for realism
    [gShadow2 setFrame:CGRectMake(0, 0, gW, gH)];
    [gShadow2 setPath:[path CGPath]];
    [gShadow2 setFillColor:[ZNNotchColor() CGColor]];
    if (pShadow) {
        [gShadow2 setShadowColor:[[UIColor blackColor] CGColor]];
        [gShadow2 setShadowOpacity:(float)(pShadowStrength * 0.35)];
        [gShadow2 setShadowRadius:16 + 14 * expandP];
        [gShadow2 setShadowOffset:CGSizeMake(0, 8 + 6 * expandP)];
        [gShadow2 setShadowPath:[path CGPath]];
    } else [gShadow2 setShadowOpacity:0];
    // hairline light along the bottom curve (glass edge catching light)
    {
        UIBezierPath *ep = [UIBezierPath bezierPath];
        CGFloat er = radius, ec = er * 0.62;
        [ep moveToPoint:CGPointMake(0, gH - er)];
        [ep addCurveToPoint:CGPointMake(er, gH)
              controlPoint1:CGPointMake(0, gH - er + ec)
              controlPoint2:CGPointMake(er - ec, gH)];
        [ep addLineToPoint:CGPointMake(gW - er, gH)];
        [ep addCurveToPoint:CGPointMake(gW, gH - er)
              controlPoint1:CGPointMake(gW - er + ec, gH)
              controlPoint2:CGPointMake(gW, gH - er + ec)];
        [gEdgeLine setFrame:CGRectMake(0, 0, gW, gH)];
        [gEdgeLine setPath:[ep CGPath]];
        [gEdgeLine setStrokeColor:[ZNC(1, 1, 1, 1) CGColor]];
        [gEdgeLine setFillColor:[[UIColor clearColor] CGColor]];
        [gEdgeLine setLineWidth:0.7];
        [gEdgeLine setOpacity:pEdgeBlend ? (float)(0.14 + 0.1 * expandP) : 0];
    }

    int pct = gBattLevel >= 0 ? (int)(gBattLevel * 100 + 0.5f) : -1;
    char buf[160];

    // ---- compact interior (notch-sized coords) ----
    // speaker slit centred slightly left, camera right of it (real notch)
    double cy = pHeight / 2;
    double spkW = pSpeakerWidth;
    double spkX = gW / 2 - spkW / 2 - 8 * compactA;
    if (!expanded) spkX = pWidth / 2 - spkW / 2 - 8;
    else spkX = gW / 2 - spkW / 2 - 8;
    [gSpeakerSlit setAlpha:pSpeaker ? compactA : 0];
    [gSpeakerSlit setHidden:!pSpeaker || compactA < 0.02];
    [gSpeakerSlit setFrame:CGRectMake(spkX, cy - 2.75, spkW, 5.5)];
    [[gSpeakerSlit layer] setCornerRadius:2.75];
    for (int i = 0; i < 11; i++) {
        double mx = spkX + 4 + i * (spkW - 8) / 10.0;
        [gMesh[i] setAlpha:(pSpeaker && pSpeakerMesh) ? compactA * 0.9 : 0];
        [gMesh[i] setHidden:!pSpeaker || !pSpeakerMesh || compactA < 0.02];
        [gMesh[i] setFrame:CGRectMake(mx - 0.9, cy - 0.9, 1.8, 1.8)];
        [[gMesh[i] layer] setCornerRadius:0.9];
    }

    // camera lens: outer glass, ring, blue-tint inner lens, glint
    double camD = pCameraSize;
    double camX = spkX + spkW + 12;
    if (camX + camD > gW - 40 && !expanded) camX = gW - 40 - camD;
    double camY = cy - camD / 2;
    double camA = pCamera ? compactA : 0;
    [gCamOuter setAlpha:camA]; [gCamOuter setHidden:camA < 0.02];
    [gCamOuter setFrame:CGRectMake(camX, camY, camD, camD)];
    [[gCamOuter layer] setCornerRadius:camD / 2];
    [[gCamOuter layer] setBorderWidth:0.8];
    [[gCamOuter layer] setBorderColor:[ZNC(0.28, 0.3, 0.36, 0.9) CGColor]];
    double ringD = camD * 0.72;
    [gCamRing setAlpha:camA]; [gCamRing setHidden:camA < 0.02];
    [gCamRing setFrame:CGRectMake(camX + (camD - ringD) / 2, camY + (camD - ringD) / 2, ringD, ringD)];
    [[gCamRing layer] setCornerRadius:ringD / 2];
    [[gCamRing layer] setBorderWidth:0.7];
    [[gCamRing layer] setBorderColor:[ZNC(0.2, 0.32, 0.55, 0.95) CGColor]];
    double lensD = camD * 0.46;
    [gCamLens setAlpha:camA]; [gCamLens setHidden:camA < 0.02];
    [gCamLens setFrame:CGRectMake(camX + (camD - lensD) / 2, camY + (camD - lensD) / 2, lensD, lensD)];
    [[gCamLens layer] setCornerRadius:lensD / 2];
    double tintD = camD * 0.3;
    [gCamTint setAlpha:pLensReflect ? camA * 0.85 : 0];
    [gCamTint setHidden:!pLensReflect || camA < 0.02];
    [gCamTint setFrame:CGRectMake(camX + camD * 0.52, camY + camD * 0.5, tintD, tintD)];
    [[gCamTint layer] setCornerRadius:tintD / 2];
    double glintD = camD * 0.2;
    [gCamGlint setAlpha:pLensReflect ? camA * 0.95 : 0];
    [gCamGlint setHidden:!pLensReflect || camA < 0.02];
    [gCamGlint setFrame:CGRectMake(camX + camD * 0.24, camY + camD * 0.18, glintD, glintD)];
    [[gCamGlint layer] setCornerRadius:glintD / 2];
    // aperture: near-black pupil at lens centre
    double apD = camD * 0.22;
    [gCamAperture setAlpha:camA]; [gCamAperture setHidden:camA < 0.02];
    [gCamAperture setFrame:CGRectMake(camX + (camD - apD) / 2, camY + (camD - apD) / 2, apD, apD)];
    [[gCamAperture layer] setCornerRadius:apD / 2];
    // second smaller glint, lower-right (multi-element glass)
    double glint2D = camD * 0.11;
    [gCamGlint2 setAlpha:pLensReflect ? camA * 0.7 : 0];
    [gCamGlint2 setHidden:!pLensReflect || camA < 0.02];
    [gCamGlint2 setFrame:CGRectMake(camX + camD * 0.66, camY + camD * 0.68, glint2D, glint2D)];
    [[gCamGlint2 layer] setCornerRadius:glint2D / 2];
    // crescent glass arc along upper-left of the outer element
    {
        UIBezierPath *ap = [UIBezierPath bezierPath];
        double acx = camX + camD / 2, acy = camY + camD / 2, ar = camD * 0.44;
        for (int i = 0; i <= 10; i++) {
            double ang = 3.6 + i * 0.14; // upper-left arc segment
            double px = acx + ar * sin(ang), py = acy - ar * sin(ang + 1.5708);
            if (i == 0) [ap moveToPoint:CGPointMake(px, py)];
            else [ap addLineToPoint:CGPointMake(px, py)];
        }
        [gLensArc setFrame:CGRectMake(0, 0, gW, gH)];
        [gLensArc setPath:[ap CGPath]];
        [gLensArc setStrokeColor:[ZNC(0.75, 0.85, 1, 1) CGColor]];
        [gLensArc setFillColor:[[UIColor clearColor] CGColor]];
        [gLensArc setLineWidth:0.9];
        [gLensArc setOpacity:pLensReflect ? (float)(camA * 0.55) : 0];
    }

    // left / right content inside notch
    // content kinds: left 0 time 1 date 2 battery 3 none;
    //                right 0 battery 1 date 2 time 3 none
    BOOL eqOn = pEQ && gPlaying && !expanded;
    const char *leftKind = pLeft == 0 ? "time" : pLeft == 1 ? "date" : pLeft == 2 ? "batt" : "";
    const char *rightKind = pRight == 0 ? "batt" : pRight == 1 ? "date" : pRight == 2 ? "time" : "";
    char leftBuf[64] = "", rightBuf[64] = "";
    if (leftKind[0] == 't') ZNTimeStr(leftBuf, sizeof(leftBuf), lt);
    else if (leftKind[0] == 'd') ZNDateStr(leftBuf, sizeof(leftBuf), lt, NO);
    else if (leftKind[0] == 'b') snprintf(leftBuf, sizeof(leftBuf), "%d%%", pct >= 0 ? pct : 0);
    if (pTimer && gTimerEnd > 0) {
        int remain = (int)(gTimerEnd - now + 0.999);
        if (remain < 0) remain = 0;
        snprintf(rightBuf, sizeof(rightBuf), "%d:%02d", remain / 60, remain % 60);
    }
    else if (rightKind[0] == 't') ZNTimeStr(rightBuf, sizeof(rightBuf), lt);
    else if (rightKind[0] == 'd') ZNDateStr(rightBuf, sizeof(rightBuf), lt, NO);
    else if (rightKind[0] == 'b') snprintf(rightBuf, sizeof(rightBuf), "%d%%", pct >= 0 ? pct : 0);

    double leftW = ZClamp(spkX - 20, 34, 84);
    [gLeft setText:[NSString stringWithUTF8String:leftBuf]];
    [gLeft setAlpha:leftKind[0] ? compactA : 0];
    [gLeft setHidden:!leftKind[0] || compactA < 0.02];
    [gLeft setFrame:CGRectMake(13, cy - 10, leftW, 20)];
    [gLeft setFont:[UIFont monospacedDigitSystemFontOfSize:pTimeSize weight:pTextWeight]];
    [gLeft setTextColor:[UIColor whiteColor]];

    double rightX = camX + camD + 7;
    double rightW = ZClamp(gW - rightX - 11, 26, 70);
    BOOL lowBatt = pct >= 0 && pct <= 20 && !gCharging;
    [gRight setText:[NSString stringWithUTF8String:rightBuf]];
    double rightA = ((rightKind[0] || (pTimer && gTimerEnd > 0)) && !eqOn) ? compactA : 0;
    [gRight setAlpha:rightA];
    [gRight setHidden:rightA < 0.02];
    [gRight setFrame:CGRectMake(rightX, cy - 10, rightW, 20)];
    [gRight setFont:[UIFont monospacedDigitSystemFontOfSize:pTimeSize weight:pTextWeight]];
    [gRight setTextColor:lowBatt ? ZNC(1, 0.35, 0.32, 1)
                        : gCharging ? ZNC(0.3, 0.9, 0.45, 1) : ZNAccent()];

    // charging bolt (compact, beside right content / over EQ slot)
    double boltA = (pBolt && gCharging && !expanded) ? compactA : 0;
    if (boltA > 0.02) {
        double bx = eqOn ? rightX - 4 : gW - 24;
        if (rightKind[0] == 'b' && !eqOn) bx = rightX + rightW - 2;
        ZNDrawBolt(gBolt, CGRectMake(bx, cy - 8, 14, 16),
                   ZNC(0.35, 0.95, 0.5, 1), boltA);
    } else [gBolt setOpacity:0];

    // mini music EQ (right zone while playing)
    for (int i = 0; i < 6; i++) {
        double bh = 4 + 11 * (0.5 + 0.5 * sin(now * (5.5 + i * 1.9) + i * 1.35));
        double bx = rightX + 2 + i * 5.6;
        if (i >= pEQBarCount) { [gBars[i] setAlpha:0]; [gBars[i] setHidden:YES]; continue; }
        [gBars[i] setBackgroundColor:ZNAccent()];
        [gBars[i] setAlpha:eqOn ? compactA : 0];
        [gBars[i] setHidden:!eqOn || compactA < 0.02];
        [gBars[i] setFrame:CGRectMake(bx, cy - bh / 2, 3.5, bh)];
        [[gBars[i] layer] setCornerRadius:1.75];
    }

    // activity dot: charging / music / low battery (honest: not a
    // notification hook, BBServer hooking is a Safe Mode risk)
    BOOL dotOn = pDot && !expanded && (gCharging || gPlaying || lowBatt);
    // static dot: idle notch is perfectly still, no breathing/pulse
    [gDot setBackgroundColor:lowBatt ? ZNC(1, 0.3, 0.28, 1) : ZNAccent()];
    [gDot setAlpha:dotOn ? compactA : 0];
    [gDot setHidden:!dotOn || compactA < 0.02];
    [gDot setFrame:CGRectMake(gW - 7 - pDotSize, 5, pDotSize, pDotSize)];
    [[gDot layer] setCornerRadius:pDotSize / 2];

    // ---- expanded card ----
    BOOL showCard = cardA > 0.02;
    // artwork / status disc
    double artSize = 52;
    double artX = 16, artY = 16;
    double artA = showCard ? cardA : 0;
    [gArt setAlpha:artA]; [gArt setHidden:!showCard];
    [gArt setFrame:CGRectMake(artX, artY, artSize, artSize)];
    [[gArt layer] setCornerRadius:14];
    [gArt setBackgroundColor:expMusic ? ZNC(0.98, 0.25, 0.35, 1)
                            : alert ? ZNC(0.1, 0.42, 0.2, 1)
                                    : ZNC(0.13, 0.13, 0.16, 1)];
    CGRect artR = CGRectMake(artX, artY, artSize, artSize);
    if (expMusic) ZNDrawNote(gNote, artR, [UIColor whiteColor], artA);
    else [gNote setOpacity:0];
    if (alert) ZNDrawBolt(gBolt, artR, ZNC(0.45, 1, 0.6, 1), artA);

    double textX = artX + artSize + 12;
    if (alert && gTimerDone) snprintf(buf, sizeof(buf), "%s", "Timer Done");
    else if (alert) snprintf(buf, sizeof(buf), "%s", gBattState == 3 ? "Fully Charged" : "Charging");
    else if (expMusic) snprintf(buf, sizeof(buf), "%s", gMusicTitle[0] ? gMusicTitle : "Now Playing");
    else ZNTimeStr(buf, sizeof(buf), lt);
    [gTitle setText:[NSString stringWithUTF8String:buf]];
    [gTitle setAlpha:artA]; [gTitle setHidden:!showCard];
    [gTitle setFrame:CGRectMake(textX, 18, gW - textX - 16, expMusic || alert ? 24 : 40)];
    [gTitle setFont:expMusic || alert ? [UIFont systemFontOfSize:17 weight:0.45]
                                      : [UIFont monospacedDigitSystemFontOfSize:34 weight:0.35]];

    if (alert && gTimerDone) snprintf(buf, sizeof(buf), "%s", "Time is up");
    else if (alert) snprintf(buf, sizeof(buf), "%d%%", pct >= 0 ? pct : 0);
    else if (expMusic) snprintf(buf, sizeof(buf), "%s", gMusicArtist[0] ? gMusicArtist : "Now Playing");
    else ZNDateStr(buf, sizeof(buf), lt, YES);
    [gSub setText:[NSString stringWithUTF8String:buf]];
    [gSub setTextColor:alert ? ZNC(0.45, 0.95, 0.58, 1) : ZNC(0.62, 0.62, 0.66, 1)];
    [gSub setAlpha:artA]; [gSub setHidden:!showCard];
    [gSub setFrame:CGRectMake(textX, expMusic || alert ? 44 : 58, (expMusic || alert || !pTimer) ? gW - textX - 16 : gW - textX - 176, 20)];
    [gSub setFont:[UIFont systemFontOfSize:alert ? 15 : 13.5 weight:0.3]];

    // battery % + bar (idle/alert card)
    BOOL showBatt = showCard && !expMusic && pct >= 0;
    snprintf(buf, sizeof(buf), "%d%%", pct >= 0 ? pct : 0);
    [gBattPct setText:[NSString stringWithUTF8String:buf]];
    [gBattPct setTextColor:lowBatt ? ZNC(1, 0.35, 0.32, 1) : ZNAccent()];
    [gBattPct setAlpha:showBatt ? cardA : 0];
    [gBattPct setHidden:!showBatt];
    [gBattPct setFrame:CGRectMake(gW - 82, 20, 66, 26)];
    [gBattPct setFont:[UIFont monospacedDigitSystemFontOfSize:20 weight:0.4]];

    double bbY = gH - 20, bbX = 16, bbW = gW - 32;
    [gBattTrack setAlpha:showBatt ? cardA : 0];
    [gBattTrack setHidden:!showBatt];
    [gBattTrack setFrame:CGRectMake(bbX, bbY, bbW, 5)];
    [[gBattTrack layer] setCornerRadius:2.5];
    [gBattFill setBackgroundColor:lowBatt ? ZNC(1, 0.3, 0.28, 1) : ZNC(0.2, 0.82, 0.4, 1)];
    [gBattFill setAlpha:showBatt ? cardA : 0];
    [gBattFill setHidden:!showBatt];
    [gBattFill setFrame:CGRectMake(bbX, bbY, bbW * ZClamp(gBattLevel, 0, 1), 5)];
    [[gBattFill layer] setCornerRadius:2.5];

    // timer row (idle card): tap cycles 1/5/10/15 min, tap again cancels
    BOOL showTimer = showCard && !expMusic && !alert && pTimer;
    if (showTimer) {
        if (gTimerEnd > 0) {
            int remain = (int)(gTimerEnd - now + 0.999);
            if (remain < 0) remain = 0;
            snprintf(buf, sizeof(buf), "Timer %d:%02d", remain / 60, remain % 60);
        } else snprintf(buf, sizeof(buf), "Timer — tap to start");
    }
    [gTimerLabel setText:[NSString stringWithUTF8String:showTimer ? buf : ""]];
    [gTimerLabel setAlpha:showTimer ? cardA : 0];
    [gTimerLabel setHidden:!showTimer];
    [gTimerLabel setFrame:CGRectMake(gW - 150, 48, 134, 18)];
    [gTimerLabel setFont:[UIFont monospacedDigitSystemFontOfSize:12.5 weight:0.35]];
    [gTimerLabel setTextColor:gTimerEnd > 0 ? ZNAccent() : ZNC(0.62, 0.62, 0.66, 1)];
    if (showTimer && gTimerEnd > 0 && gTimerTotal > 0) {
        // countdown ring around the timer label's left dot
        UIBezierPath *rp = [UIBezierPath bezierPath];
        double rcx = gW - 158, rcy = 57, rr = 7;
        double frac2 = ZClamp((gTimerEnd - now) / gTimerTotal, 0, 1);
        int steps = 24;
        for (int i = 0; i <= steps; i++) {
            double ang = -1.5708 + (i / (double)steps) * 6.2832 * frac2;
            double px = rcx + rr * sin(ang + 1.5708), py = rcy + rr * sin(ang);
            if (i == 0) [rp moveToPoint:CGPointMake(px, py)];
            else [rp addLineToPoint:CGPointMake(px, py)];
        }
        [gTimerRing setFrame:CGRectMake(0, 0, gW, gH)];
        [gTimerRing setPath:[rp CGPath]];
        [gTimerRing setStrokeColor:[ZNAccent() CGColor]];
        [gTimerRing setFillColor:[[UIColor clearColor] CGColor]];
        [gTimerRing setLineWidth:2];
        [gTimerRing setOpacity:(float)cardA];
    } else [gTimerRing setOpacity:0];

    // music progress + transport
    double ctrlA = (showCard && expMusic) ? cardA : 0;
    double progY = gH - 42;
    [gProgTrack setAlpha:ctrlA * (gDuration > 0 ? 1 : 0.35)];
    [gProgTrack setHidden:ctrlA < 0.02];
    [gProgTrack setFrame:CGRectMake(16, progY, gW - 32, 4)];
    [[gProgTrack layer] setCornerRadius:2];
    double frac = gDuration > 0 ? ZClamp(gElapsed / gDuration, 0, 1) : 0;
    [gProgFill setBackgroundColor:ZNAccent()];
    [gProgFill setAlpha:ctrlA];
    [gProgFill setHidden:ctrlA < 0.02 || gDuration <= 0];
    [gProgFill setFrame:CGRectMake(16, progY, (gW - 32) * frac, 4)];
    [[gProgFill layer] setCornerRadius:2];
    double ctrlY = gH - 18, ctrlCX = gW / 2, ctrlGap = 64;
    ZNDrawControl(gPrev, 0, CGPointMake(ctrlCX - ctrlGap, ctrlY), 1.05, ctrlA);
    ZNDrawControl(gPlay, gPlaying ? 2 : 1, CGPointMake(ctrlCX, ctrlY), 1.25, ctrlA);
    ZNDrawControl(gNext, 3, CGPointMake(ctrlCX + ctrlGap, ctrlY), 1.05, ctrlA);
}

// ---- touch: window hit-tests ONLY the notch / expanded card ----
@interface ZNotchWindow : UIWindow
@end
@implementation ZNotchWindow
- (id)hitTest:(CGPoint)p withEvent:(id)e {
    if (gFade < 0.5) return nil; // faded out (fullscreen): no touches
    // STRICT: exact notch/card rect only, nothing outside it
    double lx = p.x - gPad, ly = p.y - gPad;
    if (lx < 0 || lx > gW || ly < 0 || ly > gH) return nil;
    return [super hitTest:p withEvent:e];
}
@end

@interface ZNotchTicker : NSObject
- (void)tap:(id)g;
- (void)longPress:(id)g;
- (void)swipeDown:(id)g;
- (void)swipeUp:(id)g;
- (void)tick:(id)t;
@end
@implementation ZNotchTicker
- (void)tick:(id)t { @try { ZNUpdate(); } @catch (id e) {} }
- (void)tap:(id)g {
    @try {
        if (gFade < 0.5) return;
        // verify the touch really landed on the notch/card rect
        CGPoint tp = [(UITapGestureRecognizer *)g locationInView:gNotch];
        if (tp.x < 0 || tp.x > gW || tp.y < 0 || tp.y > gH) return;
        double now = ZNNow();
        BOOL expanded = now < gExpandUntil || now < gAlertUntil;
        // expanded music: transport zones act instead of collapsing
        if (expanded && now >= gAlertUntil && (gPlaying || gMusicSession)) {
            CGPoint loc = [(UITapGestureRecognizer *)g locationInView:gNotch];
            if (loc.y > gH - 38) {
                double cx = gW / 2, gap = 64;
                ZNHaptic();
                if (loc.x < cx - gap / 2) ZNMediaAction(0);
                else if (loc.x > cx + gap / 2) ZNMediaAction(2);
                else ZNMediaAction(1);
                gExpandUntil = now + pExpandDur;
                return;
            }
        }
        // expanded idle card: timer zone (right side) cycles durations
        if (expanded && now >= gAlertUntil && pTimer &&
            !(gPlaying || gMusicSession) &&
            tp.x > gW - 170 && tp.y > 42 && tp.y < 72) {
            ZNHaptic();
            static const double durs[] = {60, 300, 600, 900};
            if (gTimerEnd == 0) { gTimerTotal = durs[0]; }
            else {
                int idx = -1;
                for (int i = 0; i < 4; i++) if (gTimerTotal == durs[i]) idx = i;
                if (idx >= 3) { gTimerEnd = 0; gTimerTotal = 0; gExpandUntil = now + pExpandDur; gLastSec = -1; return; }
                gTimerTotal = durs[idx + 1];
            }
            gTimerEnd = now + gTimerTotal;
            gExpandUntil = now + pExpandDur;
            gLastSec = -1;
            return;
        }
        if (!pTapExpand && now >= gAlertUntil) return;
        ZNHaptic();
        if (now < gAlertUntil) { gAlertUntil = 0; }
        else if (now < gExpandUntil) gExpandUntil = 0;
        else gExpandUntil = now + pExpandDur;
        gLastSec = -1;
    } @catch (id e) {}
}
- (void)swipeDown:(id)g {
    @try {
        if (!pSwipe || gFade < 0.5) return;
        CGPoint tp = [(UISwipeGestureRecognizer *)g locationInView:gNotch];
        if (tp.x < 0 || tp.x > gW || tp.y < 0 || tp.y > gH + 14) return;
        ZNHaptic();
        gExpandUntil = ZNNow() + pExpandDur;
        gLastSec = -1;
    } @catch (id e) {}
}
- (void)swipeUp:(id)g {
    @try {
        if (!pSwipe || gFade < 0.5) return;
        CGPoint tp = [(UISwipeGestureRecognizer *)g locationInView:gNotch];
        if (tp.x < 0 || tp.x > gW || tp.y < 0 || tp.y > gH) return;
        ZNHaptic();
        gExpandUntil = 0; gAlertUntil = 0;
        gLastSec = -1;
    } @catch (id e) {}
}
- (void)longPress:(id)g {
    @try {
        if (gFade < 0.5) return;
        CGPoint lp2 = [(UILongPressGestureRecognizer *)g locationInView:gNotch];
        if (lp2.x < 0 || lp2.x > gW || lp2.y < 0 || lp2.y > gH) return;
        if ([(UILongPressGestureRecognizer *)g state] != 1) return; // began only
        if (pLongPress == 2) return;
        ZNHaptic();
        if (pLongPress == 1) { // expand
            gExpandUntil = ZNNow() + pExpandDur;
            gLastSec = -1;
            return;
        }
        // Settings shortcut (guarded; falls back to Settings root)
        id app = [UIApplication sharedApplication];
        SEL openSel = sel_registerName("openURL:options:completionHandler:");
        if (!app || ![app respondsToSelector:openSel]) return;
        Class uc = objc_getClass("NSURL");
        if (!uc) return;
        id url = objc_msgSend((id)uc, sel_registerName("URLWithString:"),
                              [NSString stringWithUTF8String:"prefs:root=ZNotch"]);
        if (url) objc_msgSend(app, openSel, url, nil, nil);
    } @catch (id e) {}
}
@end

static CAShapeLayer *ZNShape(id parent) {
    CAShapeLayer *l = [CAShapeLayer layer];
    [l setFillColor:[[UIColor clearColor] CGColor]];
    [l setStrokeColor:[[UIColor clearColor] CGColor]];
    [l setLineCap:[NSString stringWithUTF8String:"round"]];
    [l setLineJoin:[NSString stringWithUTF8String:"round"]];
    [l setOpacity:0];
    [parent addSublayer:l];
    return l;
}
static UILabel *ZNLabel(id parent, CGFloat size, CGFloat weight, id color, NSInteger align) {
    UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 100, 20)];
    [l setTextColor:color];
    [l setFont:[UIFont systemFontOfSize:size weight:weight]];
    [l setTextAlignment:align];
    [l setAdjustsFontSizeToFitWidth:YES];
    [l setMinimumScaleFactor:0.65];
    [l setUserInteractionEnabled:NO];
    [parent addSubview:l];
    return l;
}
static UIView *ZNBox(id parent, id color) {
    UIView *v = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 10)];
    [v setBackgroundColor:color];
    [v setUserInteractionEnabled:NO];
    [[v layer] setMasksToBounds:YES];
    if ([[v layer] respondsToSelector:sel_registerName("setCornerCurve:")])
        [[v layer] setCornerCurve:[NSString stringWithUTF8String:"continuous"]];
    [parent addSubview:v];
    return v;
}

static void ZNCreateInner(void);
static void ZNCreate(void *ctx) {
    (void)ctx;
    @try { ZNCreateInner(); } @catch (id e) { gWindow = nil; }
}
static void ZNCreateInner(void) {
    if (gWindow) { gLastSec = -1; ZNUpdate(); return; }
    CGRect scr = [[UIScreen mainScreen] bounds];
    gW = ZClamp(pWidth, 120, scr.size.width - 16);
    gH = pHeight;
    gWindow = [[ZNotchWindow alloc] initWithFrame:
        CGRectMake(scr.size.width / 2 - gW / 2 - gPad, -gPad,
                   gW + gPad * 2, gH + gPad * 2)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow];
           if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:10000.0]; // above apps/Lock Screen, notch-sized only
    @try { [gWindow _setSecure:YES]; } @catch (id e) {}
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:YES];
    UIViewController *vc = [[UIViewController alloc] init];
    gRoot = [[UIView alloc] initWithFrame:CGRectMake(0, 0, gW + gPad * 2, gH + gPad * 2)];
    [gRoot setBackgroundColor:[UIColor clearColor]];
    [vc setView:gRoot];
    [gWindow setRootViewController:vc];

    gNotch = [[UIView alloc] initWithFrame:CGRectMake(gPad, gPad, gW, gH)];
    [gNotch setBackgroundColor:[UIColor clearColor]];
    [gNotch setUserInteractionEnabled:YES];
    [gRoot addSubview:gNotch];

    gShadow2 = [CAShapeLayer layer];
    [gShadow2 setFillColor:[[UIColor blackColor] CGColor]];
    [[gNotch layer] addSublayer:gShadow2];
    gShape = [CAShapeLayer layer];
    [gShape setFillColor:[[UIColor blackColor] CGColor]];
    if ([gShape respondsToSelector:sel_registerName("setCornerCurve:")])
        [gShape setCornerCurve:[NSString stringWithUTF8String:"continuous"]];
    [[gNotch layer] addSublayer:gShape];

    // expanded card pieces (below compact details in z-order is fine:
    // compact fades out as card fades in)
    gArt = ZNBox(gNotch, ZNC(0.13, 0.13, 0.16, 1));
    gBattTrack = ZNBox(gNotch, ZNC(1, 1, 1, 0.22));
    gBattFill = ZNBox(gNotch, ZNC(0.2, 0.82, 0.4, 1));
    gProgTrack = ZNBox(gNotch, ZNC(1, 1, 1, 0.22));
    gProgFill = ZNBox(gNotch, ZNAccent());
    gTitle = ZNLabel(gNotch, 17, 0.45, [UIColor whiteColor], 0);
    gSub = ZNLabel(gNotch, 13.5, 0.3, ZNC(0.62, 0.62, 0.66, 1), 0);
    gBattPct = ZNLabel(gNotch, 20, 0.4, ZNAccent(), 2);
    gTimerLabel = ZNLabel(gNotch, 12.5, 0.35, ZNC(0.62, 0.62, 0.66, 1), 2);

    // compact details
    gLeft = ZNLabel(gNotch, 13, 0.4, [UIColor whiteColor], 0);
    gRight = ZNLabel(gNotch, 13, 0.4, ZNAccent(), 2);
    gSpeakerSlit = ZNBox(gNotch, ZNC(0.16, 0.16, 0.18, 1));
    for (int i = 0; i < 11; i++) gMesh[i] = ZNBox(gNotch, ZNC(0.02, 0.02, 0.03, 1));
    gCamOuter = ZNBox(gNotch, ZNC(0.04, 0.05, 0.09, 1));
    gCamRing = ZNBox(gNotch, ZNC(0.05, 0.09, 0.18, 1));
    gCamLens = ZNBox(gNotch, ZNC(0.10, 0.20, 0.42, 1));
    gCamTint = ZNBox(gNotch, ZNC(0.35, 0.25, 0.75, 0.55));
    gCamGlint = ZNBox(gNotch, ZNC(1, 1, 1, 0.9));
    gCamAperture = ZNBox(gNotch, ZNC(0.01, 0.01, 0.03, 1));
    gCamGlint2 = ZNBox(gNotch, ZNC(1, 1, 1, 0.75));
    gDot = ZNBox(gNotch, ZNAccent());
    for (int i = 0; i < 6; i++) gBars[i] = ZNBox(gNotch, ZNAccent());

    gEdgeLine = ZNShape([gNotch layer]);
    gLensArc = ZNShape([gNotch layer]);
    gTimerRing = ZNShape([gNotch layer]);
    gBolt = ZNShape([gNotch layer]);
    gNote = ZNShape([gNotch layer]);
    gPrev = ZNShape([gNotch layer]);
    gPlay = ZNShape([gNotch layer]);
    gNext = ZNShape([gNotch layer]);

    static ZNotchTicker *ticker = nil;
    ticker = [[ZNotchTicker alloc] init];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]
        initWithTarget:ticker action:sel_registerName("tap:")];
    [gNotch addGestureRecognizer:tap];
    UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc]
        initWithTarget:ticker action:sel_registerName("longPress:")];
    [lp setMinimumPressDuration:0.45];
    [gNotch addGestureRecognizer:lp];
    UISwipeGestureRecognizer *sd = [[UISwipeGestureRecognizer alloc]
        initWithTarget:ticker action:sel_registerName("swipeDown:")];
    [sd setDirection:8]; // down
    [gNotch addGestureRecognizer:sd];
    UISwipeGestureRecognizer *su = [[UISwipeGestureRecognizer alloc]
        initWithTarget:ticker action:sel_registerName("swipeUp:")];
    [su setDirection:4]; // up
    [gNotch addGestureRecognizer:su];

    [gWindow setHidden:NO];
    gLastSec = -1;
    ZNUpdate();
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 30.0 target:ticker
                                   selector:sel_registerName("tick:")
                                   userInfo:nil repeats:YES];
}

static void ZNPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    ZNLoadPrefs();
    dispatch_async_f(&_dispatch_main_q, 0, ZNCreate);
}

__attribute__((constructor))
static void ZNotchInit(void) {
    ZNLoadPrefs();
    CFStringRef name = ZNStr("com.ztr.znotch/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                    0, ZNPrefsChanged, name, 0, 4);
    CFRelease(name);
    // delayed creation: never hook SpringBoard launch (crash safety)
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZNCreate);
}
