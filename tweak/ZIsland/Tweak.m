// ZIsland 3.0.0 — free Dynamic Island tweak by taym (ZTR)
// SpringBoard only. Black pill at the top centre with Apple Dynamic
// Island proportions scaled for home-button iPhones (6s Plus):
//   idle compact pill 126x34 (time, battery %, camera lens)
//   music compact: artwork disc + title + equalizer bars
//   minimal: detached dot beside the pill for a second activity
//            (charging / low battery while music is playing)
//   expanded card ~330x110 on tap: artwork, title, artist, vector
//            prev / play-pause / next controls, progress bar
//   charging / low-battery expanded alert, auto-collapses
// Spring morph with overshoot, content crossfade, concentric corners,
// shadow depth. All glyphs are vector-drawn (CAShapeLayer), no emoji.
// Deep live Settings customization.
// SAFETY: the window is only ever pill-sized (+ shadow padding and the
// minimal dot) and hit-tests locally, so touches outside the pill
// always pass through. Never a full-screen interactive window. No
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
- (void)addSublayer:(id)l;
- (void)setPath:(void *)p;
- (void)setStrokeColor:(void *)c;
- (void)setFillColor:(void *)c;
- (void)setLineWidth:(CGFloat)w;
- (void)setLineCap:(id)c;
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
+ (id)bezierPathWithRoundedRect:(CGRect)r cornerRadius:(CGFloat)cr;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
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
@end
@interface UITapGestureRecognizer : UIGestureRecognizer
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
void dispatch_async_f(void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZIStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences (deep Settings, all live-applied, all clamped) ----
// Keys enabled/showMusic/showBattery/pillWidth kept from 2.x so old
// settings survive the upgrade.
static BOOL pEnabled = YES, pMusic = YES, pChargeAlert = YES, pLowAlert = YES;
static BOOL pTapExpand = YES, pShowTime = YES, pShowBattery = YES, pHaptic = YES;
static double pSizeScale = 1.0, pPosY = 8, pMorphSpeed = 1.0, pBounce = 0.5;
static double pCorner = 36, pIdleWidth = 126, pLowThreshold = 20, pAutoCollapse = 5;
static long pAccent = 1; // 0 White, 1 Green, 2 Blue, 3 Red, 4 Gold

static double ZClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static double ZAbs(double v) { return v < 0 ? -v : v; }
static CFTypeRef ZIPref(const char *key) {
    CFStringRef d = ZIStr("com.ztr.zisland");
    CFStringRef k = ZIStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d);
    return v;
}
static BOOL ZIPrefBool(const char *key, BOOL def) {
    CFTypeRef v = ZIPref(key);
    if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZIPrefNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZIPref(key);
    if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZClamp(r, lo, hi);
}
static void ZILoadPrefs(void) {
    pEnabled      = ZIPrefBool("enabled", YES);
    pMusic        = ZIPrefBool("showMusic", YES);
    pChargeAlert  = ZIPrefBool("chargingAlert", YES);
    pLowAlert     = ZIPrefBool("lowBatteryAlert", YES);
    pTapExpand    = ZIPrefBool("tapToExpand", YES);
    pShowTime     = ZIPrefBool("showTime", YES);
    pShowBattery  = ZIPrefBool("showBattery", YES);
    pHaptic       = ZIPrefBool("haptic", YES);
    pSizeScale    = ZIPrefNum("sizeScale", 1.0, 0.7, 1.4);
    pPosY         = ZIPrefNum("positionY", 8, 0, 60);
    pMorphSpeed   = ZIPrefNum("morphSpeed", 1.0, 0.5, 2.0);
    pBounce       = ZIPrefNum("springBounce", 0.5, 0.0, 1.0);
    pCorner       = ZIPrefNum("cornerRadius", 36, 12, 48);
    pIdleWidth    = ZIPrefNum("pillWidth", 126, 90, 180);
    pLowThreshold = ZIPrefNum("lowThreshold", 20, 5, 50);
    pAutoCollapse = ZIPrefNum("autoCollapse", 5, 2, 15);
    pAccent       = (long)ZIPrefNum("accentColor", 1, 0, 4);
}

// ---- state ----
enum { ZI_IDLE = 0, ZI_MUSIC = 1, ZI_CHARGE = 2, ZI_LOW = 3, ZI_EXPANDED = 4, ZI_ALERT = 5 };
static UIWindow *gWindow = nil;
static UIView *gRoot = nil, *gShadow = nil, *gPill = nil, *gMinDot = nil, *gMinShadow = nil;
static UIView *gArt = nil, *gCamera = nil, *gLens = nil;
static UIView *gBars[4] = {0, 0, 0, 0};
static UIView *gProgTrack = nil, *gProgFill = nil, *gBattTrack = nil, *gBattFill = nil;
static UILabel *gTime = nil, *gRight = nil, *gCompactTitle = nil;
static UILabel *gTitle = nil, *gSub = nil, *gBigTime = nil;
static CAShapeLayer *gNote = nil, *gBolt = nil, *gBattGlyph = nil, *gBoltMin = nil, *gBattMin = nil;
static CAShapeLayer *gPrev = nil, *gPlay = nil, *gNext = nil;
static double gW = 126, gH = 34, gVW = 0, gVH = 0;      // spring size
static double gMinScale = 0, gMinVel = 0;               // minimal dot spring
static double gFadeIdle = 1, gFadeMusic = 0, gFadeCharge = 0, gFadeLow = 0;
static double gManualUntil = 0, gAlertUntil = 0;
static int gAlertKind = 0;                              // ZI_CHARGE / ZI_LOW
static int gMode = ZI_IDLE, gTick = 0;
static BOOL gPlaying = NO, gMusicSession = NO;
static BOOL gCharging = NO, gWasCharging = NO, gBattInit = NO;
static BOOL gLowArmed = YES, gLowCond = NO;
static float gBattLevel = -1;
static char gMusicTitle[128] = "";
static char gMusicArtist[128] = "";
static double gElapsed = 0, gDuration = 0;
static CGFloat gPad = 24;                               // shadow padding in window

static double ZINow(void) {
    struct timeval tv; gettimeofday(&tv, 0);
    return tv.tv_sec + tv.tv_usec / 1000000.0;
}
static id ZIC(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static id ZIAccent(void) {
    switch (pAccent) {
        case 1: return ZIC(0.2, 0.82, 0.4, 1);    // green
        case 2: return ZIC(0.25, 0.55, 1, 1);     // blue
        case 3: return ZIC(1, 0.3, 0.28, 1);      // red
        case 4: return ZIC(1, 0.8, 0.25, 1);      // gold
        default: return [UIColor whiteColor];
    }
}
static double ZISmooth(double x) { x = ZClamp(x, 0, 1); return x * x * (3 - 2 * x); }
static void ZIHaptic(void) {
    if (!pHaptic) return;
    @try {
        Class c = objc_getClass("UIImpactFeedbackGenerator");
        if (!c) return;
        id gen = objc_msgSend(objc_msgSend((id)c, sel_registerName("alloc")),
                              sel_registerName("initWithStyle:"), (NSInteger)1); // medium
        if (gen) objc_msgSend(gen, sel_registerName("impactOccurred"));
    } @catch (id e) {}
}

// ---- now playing (runtime lookup, guarded) ----
static id ZIMediaController(void) {
    Class c = objc_getClass("SBMediaController");
    if (!c) return nil;
    return objc_msgSend((id)c, sel_registerName("sharedInstance"));
}
static void ZICopyInfoString(id info, const char *key, const char *alt, char *dst, unsigned long cap) {
    id v = [info objectForKey:[NSString stringWithUTF8String:key]];
    if (!v && alt) v = [info objectForKey:[NSString stringWithUTF8String:alt]];
    if (v && [v respondsToSelector:sel_registerName("UTF8String")]) {
        const char *s = [(NSString *)v UTF8String];
        if (s && s[0]) snprintf(dst, cap, "%s", s);
    }
}
static double ZIInfoNum(id info, const char *key) {
    id v = [info objectForKey:[NSString stringWithUTF8String:key]];
    return v ? [(NSNumber *)v doubleValue] : 0;
}
static void ZIReadMusic(void) {
    gPlaying = NO;
    if (!pMusic) { gMusicSession = NO; return; }
    @try {
        id mc = ZIMediaController();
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
                ZICopyInfoString(info, "kMRMediaRemoteNowPlayingInfoTitle", "title",
                                 gMusicTitle, sizeof(gMusicTitle));
                ZICopyInfoString(info, "kMRMediaRemoteNowPlayingInfoArtist", "artist",
                                 gMusicArtist, sizeof(gMusicArtist));
                double dur = ZIInfoNum(info, "kMRMediaRemoteNowPlayingInfoDuration");
                double ela = ZIInfoNum(info, "kMRMediaRemoteNowPlayingInfoElapsedTime");
                if (dur > 0) { gDuration = dur; gElapsed = ela; }
                gMusicSession = gMusicTitle[0] != 0;
            }
        }
    } @catch (id e) {}
}
static void ZIMediaAction(int which) { // 0 prev, 1 play/pause, 2 next
    @try {
        id mc = ZIMediaController();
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
    gTick = 14; // re-read now playing on next tick
}

// ---- vector glyphs (no emoji, no font glyphs) ----
// Music note silhouette centred in rect r.
static void ZIDrawNote(CAShapeLayer *layer, CGRect r, id color, double alpha) {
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
// Lightning bolt centred in rect r.
static void ZIDrawBolt(CAShapeLayer *layer, CGRect r, id color, double alpha) {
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
// Battery outline + cap centred in rect r (level shown by % + bar).
static void ZIDrawBattery(CAShapeLayer *layer, CGRect r, id color, double alpha) {
    CGFloat cx = r.origin.x + r.size.width / 2, cy = r.origin.y + r.size.height / 2;
    CGFloat s = r.size.height / 24.0;
    CGFloat bw = 16 * s, bh = 9.5 * s;
    UIBezierPath *p = [UIBezierPath bezierPathWithRoundedRect:
        CGRectMake(cx - bw / 2 - s, cy - bh / 2, bw, bh) cornerRadius:3 * s];
    [p appendPath:[UIBezierPath bezierPathWithRoundedRect:
        CGRectMake(cx + bw / 2, cy - 2.2 * s, 2 * s, 4.4 * s) cornerRadius:1 * s]];
    [layer setPath:[p CGPath]];
    [layer setFillColor:[[UIColor clearColor] CGColor]];
    [layer setStrokeColor:[color CGColor]];
    [layer setLineWidth:1.4 * s + 0.4];
    [layer setOpacity:(float)alpha];
}
// Transport controls: kind 0 prev, 1 play, 2 pause, 3 next.
static void ZIDrawControl(CAShapeLayer *layer, int kind, CGPoint c, CGFloat s, double alpha) {
    UIBezierPath *p = [UIBezierPath bezierPath];
    if (kind == 1) { // play triangle
        [p moveToPoint:CGPointMake(c.x - 6 * s, c.y - 9 * s)];
        [p addLineToPoint:CGPointMake(c.x + 9 * s, c.y)];
        [p addLineToPoint:CGPointMake(c.x - 6 * s, c.y + 9 * s)];
        [p closePath];
    } else if (kind == 2) { // pause bars
        [p appendPath:[UIBezierPath bezierPathWithRoundedRect:
            CGRectMake(c.x - 8 * s, c.y - 9 * s, 5.5 * s, 18 * s) cornerRadius:1.8 * s]];
        [p appendPath:[UIBezierPath bezierPathWithRoundedRect:
            CGRectMake(c.x + 2.5 * s, c.y - 9 * s, 5.5 * s, 18 * s) cornerRadius:1.8 * s]];
    } else { // prev / next: bar + triangle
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

// ---- main update (30 Hz) ----
static void ZIUpdate(void) {
    if (!gWindow) return;
    gTick++;
    double now = ZINow();
    double dt = 1.0 / 30.0;
    if (gTick % 15 == 1) ZIReadMusic();
    if (gPlaying && gDuration > 0 && gElapsed < gDuration) gElapsed += dt;

    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    gBattLevel = [dev batteryLevel];
    NSInteger bst = [dev batteryState];
    gCharging = (bst == 2 || bst == 3);
    gLowCond = (gBattLevel >= 0 && gBattLevel * 100 <= pLowThreshold && !gCharging);
    if (!gBattInit) { gBattInit = YES; gWasCharging = gCharging; gLowArmed = !gLowCond; }
    if (pChargeAlert && gCharging && !gWasCharging) {
        gAlertKind = ZI_CHARGE; gAlertUntil = now + pAutoCollapse; gManualUntil = 0;
    }
    gWasCharging = gCharging;
    if (pLowAlert && gLowCond && gLowArmed) {
        gLowArmed = NO;
        gAlertKind = ZI_LOW; gAlertUntil = now + pAutoCollapse; gManualUntil = 0;
    }
    if (gBattLevel >= 0 && gBattLevel * 100 > pLowThreshold + 5) gLowArmed = YES;

    CGRect scr = [[UIScreen mainScreen] bounds];
    BOOL landscape = scr.size.width > scr.size.height;
    if (!pEnabled || landscape) { [gWindow setHidden:YES]; return; }
    [gWindow setHidden:NO];

    BOOL music = pMusic && gPlaying;
    BOOL alert = (now < gAlertUntil) && gAlertKind != 0 &&
                 ((gAlertKind == ZI_CHARGE && pChargeAlert) ||
                  (gAlertKind == ZI_LOW && pLowAlert));
    BOOL expanded = !alert && now < gManualUntil;
    BOOL expMusic = expanded && pMusic && (gPlaying || gMusicSession);
    int mode;
    if (alert) mode = ZI_ALERT;
    else if (expanded) mode = ZI_EXPANDED;
    else if (music) mode = ZI_MUSIC;
    else if (gCharging && pChargeAlert) mode = ZI_CHARGE;
    else if (gLowCond && pLowAlert) mode = ZI_LOW;
    else mode = ZI_IDLE;
    gMode = mode;
    // minimal dot: second activity while music owns the pill
    BOOL minimal = (mode == ZI_MUSIC) &&
                   ((gCharging && pChargeAlert) || (gLowCond && pLowAlert));
    BOOL minLow = minimal && !(gCharging && pChargeAlert);

    double s = pSizeScale;
    double maxW = scr.size.width - 24;
    double targetW, targetH;
    switch (mode) {
        case ZI_MUSIC:  targetW = 212 * s; targetH = 34 * s; break;
        case ZI_CHARGE:
        case ZI_LOW:    targetW = 168 * s; targetH = 34 * s; break;
        case ZI_ALERT:  targetW = 330 * s; targetH = 92 * s; break;
        case ZI_EXPANDED: targetW = 330 * s; targetH = 110 * s; break;
        default:        targetW = pIdleWidth * s; targetH = 34 * s; break;
    }
    if (targetW > maxW) targetW = maxW;
    if (targetH > 150) targetH = 150;

    // spring morph with overshoot (substepped for stability)
    double k = 200 * pMorphSpeed * pMorphSpeed;
    double damp = (27 - 17 * pBounce) * pMorphSpeed;
    for (int i = 0; i < 3; i++) {
        double h = dt / 3;
        gVW += ((targetW - gW) * k - gVW * damp) * h;
        gVH += ((targetH - gH) * k - gVH * damp) * h;
        gW += gVW * h; gH += gVH * h;
        double mk = 260 * pMorphSpeed * pMorphSpeed;
        gMinVel += (((minimal ? 1 : 0) - gMinScale) * mk - gMinVel * damp) * h;
        gMinScale += gMinVel * h;
    }
    gW = ZClamp(gW, 56, maxW + 14);   // allow a little overshoot past cap
    gH = ZClamp(gH, 24, 158);
    gMinScale = ZClamp(gMinScale, 0, 1.25);
    if (ZAbs(targetW - gW) < 0.15 && ZAbs(gVW) < 2) { gW = targetW; gVW = 0; }
    if (ZAbs(targetH - gH) < 0.15 && ZAbs(gVH) < 2) { gH = targetH; gVH = 0; }

    // content crossfades
    double fadeStep = dt * 9; if (fadeStep > 1) fadeStep = 1;
    gFadeIdle   += ((mode == ZI_IDLE ? 1 : 0) - gFadeIdle) * fadeStep;
    double musicTarget = ((mode == ZI_MUSIC) || expMusic) ? 1 : 0;
    gFadeMusic  += (musicTarget - gFadeMusic) * fadeStep;
    double expandP = ZISmooth((gH - 36 * s) / (56 * s));
    BOOL bigCard = (mode == ZI_EXPANDED || mode == ZI_ALERT);
    double expA = bigCard ? expandP : 1 - expandP;   // expanded content
    double pillA = bigCard ? 1 - expandP : 1;        // compact content
    double idleA = gFadeIdle * pillA;
    double musicA = gFadeMusic;
    double chargeA = (mode == ZI_CHARGE || (mode == ZI_ALERT && gAlertKind == ZI_CHARGE)) ? 1 : 0;
    double lowA = (mode == ZI_LOW || (mode == ZI_ALERT && gAlertKind == ZI_LOW)) ? 1 : 0;
    gFadeCharge += (chargeA - gFadeCharge) * fadeStep;
    gFadeLow += (lowA - gFadeLow) * fadeStep;
    chargeA = gFadeCharge; lowA = gFadeLow;

    // window: pill-sized (+ shadow pad + minimal dot), main pill centred
    double dotD = 34 * s * gMinScale;
    double gap = 10 * s;
    double winW = gPad * 2 + gW + (gMinScale > 0.02 ? gap + dotD : 0);
    double winH = gPad * 2 + gH;
    [gWindow setFrame:CGRectMake(scr.size.width / 2 - gW / 2 - gPad, pPosY - gPad, winW, winH)];
    [gRoot setFrame:CGRectMake(0, 0, winW, winH)];
    CGRect pillR = CGRectMake(gPad, gPad, gW, gH);
    [gShadow setFrame:pillR];
    [gPill setFrame:pillR];
    double corner = pCorner * s < gH / 2 ? pCorner * s : gH / 2;
    [[gPill layer] setCornerRadius:corner];
    [[gShadow layer] setCornerRadius:corner];
    [[gShadow layer] setShadowOpacity:(float)(0.32 + 0.22 * expandP)];
    [[gShadow layer] setShadowRadius:12 + 10 * expandP];

    // minimal dot (glyph layers are sublayers: dot-local coords)
    BOOL showMin = gMinScale > 0.02;
    [gMinDot setHidden:!showMin];
    [gMinShadow setHidden:!showMin];
    if (showMin) {
        CGRect dotR = CGRectMake(gPad + gW + gap, gPad + (gH - dotD) / 2, dotD, dotD);
        [gMinDot setFrame:dotR];
        [gMinShadow setFrame:dotR];
        [[gMinDot layer] setCornerRadius:dotD / 2];
        [[gMinShadow layer] setCornerRadius:dotD / 2];
        id minCol = minLow ? ZIC(1, 0.3, 0.28, 1) : ZIC(0.2, 0.82, 0.4, 1);
        double glyphA = ZClamp(gMinScale, 0, 1);
        CGRect local = CGRectMake(0, 0, dotD, dotD);
        if (minLow) {
            ZIDrawBattery(gBattMin, local, minCol, glyphA);
            [gBoltMin setOpacity:0];
        } else {
            ZIDrawBolt(gBoltMin, local, minCol, glyphA);
            [gBattMin setOpacity:0];
        }
    }

    // ---- text ----
    time_t tnow = time(0);
    struct tm *lt = localtime(&tnow);
    char buf[160];
    int pct = gBattLevel >= 0 ? (int)(gBattLevel * 100 + 0.5f) : -1;

    // idle: time left, battery % right, camera lens far right
    snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gTime setText:[NSString stringWithUTF8String:buf]];
    [gTime setAlpha:pShowTime ? idleA : 0];
    [gTime setHidden:!pShowTime || idleA < 0.02];
    [gTime setFrame:CGRectMake(14 * s, (gH - 20 * s) / 2, 52 * s, 20 * s)];
    [gTime setFont:[UIFont monospacedDigitSystemFontOfSize:14 * s weight:0.4]];

    BOOL expIdle = (mode == ZI_EXPANDED && !expMusic);
    BOOL showRight = (mode == ZI_IDLE && pShowBattery && pct >= 0) ||
                     mode == ZI_CHARGE || mode == ZI_LOW;
    if (pct >= 0) snprintf(buf, sizeof(buf), "%d%%", pct);
    else snprintf(buf, sizeof(buf), "--%%");
    [gRight setText:[NSString stringWithUTF8String:buf]];
    [gRight setTextColor:(mode == ZI_LOW) ? ZIC(1, 0.35, 0.32, 1)
                       : (mode == ZI_CHARGE) ? ZIC(0.3, 0.9, 0.45, 1) : ZIAccent()];
    double rightA = showRight ? (mode == ZI_IDLE ? idleA : pillA) : 0;
    [gRight setAlpha:rightA];
    [gRight setHidden:rightA < 0.02];
    CGFloat rightInset = (mode == ZI_IDLE) ? 30 * s : 14 * s; // room for lens in idle
    [gRight setFrame:CGRectMake(gW - rightInset - 46 * s, (gH - 20 * s) / 2, 46 * s, 20 * s)];
    [gRight setFont:[UIFont monospacedDigitSystemFontOfSize:14 * s weight:0.4]];

    // camera lens (idle only), concentric rings
    double camD = 11 * s;
    [gCamera setAlpha:idleA];
    [gCamera setHidden:idleA < 0.02];
    [gCamera setFrame:CGRectMake(gW - 13 * s - camD, (gH - camD) / 2, camD, camD)];
    [[gCamera layer] setCornerRadius:camD / 2];
    double lensD = 4.5 * s;
    [gLens setAlpha:idleA];
    [gLens setHidden:idleA < 0.02];
    [gLens setFrame:CGRectMake(gW - 13 * s - camD + (camD - lensD) / 2,
                               (gH - lensD) / 2, lensD, lensD)];
    [[gLens layer] setCornerRadius:lensD / 2];

    // ---- artwork / status disc, morphs disc -> card artwork ----
    double artCompact = 24 * s;
    double artCard = (mode == ZI_ALERT) ? 46 * s : 56 * s;
    double artSize = artCompact + (artCard - artCompact) * expandP;
    double artX = 5 * s + (14 * s - 5 * s) * expandP;
    double artY = (gH - artSize) / 2;
    if (expMusic) artY = 14 * s + ((gH - artSize) / 2 - 14 * s) * (1 - expandP);
    double artA = ZClamp(musicA + chargeA + lowA, 0, 1);
    [gArt setAlpha:artA];
    [gArt setHidden:artA < 0.02];
    [gArt setFrame:CGRectMake(artX, artY, artSize, artSize)];
    double artCorner = artSize / 2 + (ZClamp(corner - 14 * s, 8 * s, 20 * s) - artSize / 2) * expandP;
    [[gArt layer] setCornerRadius:artCorner];
    [gArt setBackgroundColor: musicA > 0.5 ? ZIC(0.98, 0.25, 0.35, 1)
                            : lowA > 0.5 ? ZIC(0.55, 0.12, 0.1, 1)
                                         : ZIC(0.1, 0.42, 0.2, 1)];
    CGRect artR = CGRectMake(artX, artY, artSize, artSize);
    ZIDrawNote(gNote, artR, [UIColor whiteColor], artA * musicA);
    ZIDrawBolt(gBolt, artR, ZIC(0.45, 1, 0.6, 1), artA * chargeA);
    ZIDrawBattery(gBattGlyph, artR, ZIC(1, 0.5, 0.47, 1), artA * lowA);

    // compact music title + equalizer
    [gCompactTitle setText:[NSString stringWithUTF8String:
        gMusicTitle[0] ? gMusicTitle : "Now Playing"]];
    double ctA = (mode == ZI_MUSIC) ? pillA * musicA : 0;
    [gCompactTitle setAlpha:ctA];
    [gCompactTitle setHidden:ctA < 0.02];
    [gCompactTitle setFrame:CGRectMake(artX + artSize + 8 * s, (gH - 20 * s) / 2,
                                       gW - artSize - 74 * s, 20 * s)];
    [gCompactTitle setFont:[UIFont systemFontOfSize:13.5 * s weight:0.35]];
    for (int i = 0; i < 4; i++) {
        double bh = (5 + 10 * (0.5 + 0.5 * sin(now * (5.5 + i * 1.9) + i * 1.35))) * s;
        double bx = gW - 34 * s + i * 6.5 * s;
        [gBars[i] setBackgroundColor:ZIAccent()];
        [gBars[i] setAlpha:ctA];
        [gBars[i] setHidden:ctA < 0.02];
        [gBars[i] setFrame:CGRectMake(bx, (gH - bh) / 2, 3.5 * s, bh)];
        [[gBars[i] layer] setCornerRadius:1.75 * s];
    }

    // ---- expanded card content ----
    double cardA = bigCard ? expA : 0;
    double textX = artX + artSize + 12 * s;
    if (mode == ZI_ALERT) {
        if (gAlertKind == ZI_CHARGE)
            snprintf(buf, sizeof(buf), "%s", bst == 3 ? "Fully Charged" : "Charging");
        else
            snprintf(buf, sizeof(buf), "Low Battery");
    } else if (expMusic) {
        snprintf(buf, sizeof(buf), "%s", gMusicTitle[0] ? gMusicTitle : "Now Playing");
    } else {
        snprintf(buf, sizeof(buf), "%s", pct >= 0 ? "Battery" : "ZIsland");
    }
    [gTitle setText:[NSString stringWithUTF8String:buf]];
    [gTitle setAlpha:expIdle ? 0 : cardA];
    [gTitle setHidden:cardA < 0.02 || expIdle];
    double titleY = (mode == ZI_ALERT) ? gH / 2 - 24 * s : 18 * s;
    [gTitle setFrame:CGRectMake(textX, titleY, gW - textX - 16 * s, 24 * s)];
    [gTitle setFont:[UIFont systemFontOfSize:17 * s weight:0.45]];

    if (mode == ZI_ALERT) {
        if (pct >= 0) snprintf(buf, sizeof(buf), "%d%%", pct);
        else snprintf(buf, sizeof(buf), "%s", gAlertKind == ZI_CHARGE ? "Plugged in" : "Plug in soon");
    } else if (expMusic) {
        snprintf(buf, sizeof(buf), "%s", gMusicArtist[0] ? gMusicArtist : "Now Playing");
    } else {
        static const char *days[] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
        static const char *mons[] = {"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"};
        int wd = lt->tm_wday < 0 ? 0 : (lt->tm_wday > 6 ? 6 : lt->tm_wday);
        int mo = lt->tm_mon < 0 ? 0 : (lt->tm_mon > 11 ? 11 : lt->tm_mon);
        snprintf(buf, sizeof(buf), "%s, %s %d", days[wd], mons[mo], lt->tm_mday);
    }
    [gSub setText:[NSString stringWithUTF8String:buf]];
    [gSub setTextColor:(mode == ZI_ALERT && gAlertKind == ZI_LOW) ? ZIC(1, 0.45, 0.42, 1)
                     : (mode == ZI_ALERT) ? ZIC(0.45, 0.95, 0.58, 1)
                                          : ZIC(0.62, 0.62, 0.66, 1)];
    [gSub setAlpha:cardA];
    [gSub setHidden:cardA < 0.02];
    double subX = expIdle ? 20 * s : textX;
    double subY = expIdle ? 62 * s : titleY + 25 * s;
    [gSub setFrame:CGRectMake(subX, subY, gW - subX - 16 * s, 20 * s)];
    [gSub setFont:[UIFont systemFontOfSize:(mode == ZI_ALERT ? 15 : 13.5) * s weight:0.3]];

    // big clock for idle expanded card
    snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
    [gBigTime setText:[NSString stringWithUTF8String:buf]];
    [gBigTime setAlpha:expIdle ? cardA : 0];
    [gBigTime setHidden:!expIdle || cardA < 0.02];
    [gBigTime setFrame:CGRectMake(20 * s, 14 * s, 150 * s, 44 * s)];
    [gBigTime setFont:[UIFont monospacedDigitSystemFontOfSize:36 * s weight:0.35]];

    // battery bar (alert + idle card)
    BOOL showBattBar = (mode == ZI_ALERT || expIdle) && pct >= 0;
    double bbA = showBattBar ? cardA : 0;
    double bbX = expIdle ? 20 * s : textX;
    double bbY = gH - 22 * s;
    double bbW = gW - bbX - 20 * s;
    [gBattTrack setAlpha:bbA];
    [gBattTrack setHidden:bbA < 0.02];
    [gBattTrack setFrame:CGRectMake(bbX, bbY, bbW, 5 * s)];
    [[gBattTrack layer] setCornerRadius:2.5 * s];
    [gBattFill setBackgroundColor:(mode == ZI_ALERT && gAlertKind == ZI_LOW)
        ? ZIC(1, 0.3, 0.28, 1) : ZIC(0.2, 0.82, 0.4, 1)];
    [gBattFill setAlpha:bbA];
    [gBattFill setHidden:bbA < 0.02];
    [gBattFill setFrame:CGRectMake(bbX, bbY, bbW * ZClamp(gBattLevel, 0, 1), 5 * s)];
    [[gBattFill layer] setCornerRadius:2.5 * s];
    if (expIdle && pct >= 0) { // % at right of big clock
        snprintf(buf, sizeof(buf), "%d%%", pct);
        [gRight setText:[NSString stringWithUTF8String:buf]];
        [gRight setTextColor:ZIAccent()];
        [gRight setAlpha:cardA];
        [gRight setHidden:cardA < 0.02];
        [gRight setFrame:CGRectMake(gW - 86 * s, 24 * s, 66 * s, 26 * s)];
        [gRight setFont:[UIFont monospacedDigitSystemFontOfSize:20 * s weight:0.4]];
    }

    // transport controls + progress (expanded music)
    double ctrlA = expMusic ? cardA : 0;
    double ctrlY = gH - 18 * s;
    double ctrlCX = gW / 2;
    double ctrlGap = 64 * s;
    ZIDrawControl(gPrev, 0, CGPointMake(ctrlCX - ctrlGap, ctrlY), 1.05 * s, ctrlA);
    ZIDrawControl(gPlay, gPlaying ? 2 : 1, CGPointMake(ctrlCX, ctrlY), 1.25 * s, ctrlA);
    ZIDrawControl(gNext, 3, CGPointMake(ctrlCX + ctrlGap, ctrlY), 1.05 * s, ctrlA);
    double progY = 74 * s;
    double progX = 20 * s, progW = gW - 40 * s;
    [gProgTrack setAlpha:ctrlA * (gDuration > 0 ? 1 : 0.35)];
    [gProgTrack setHidden:ctrlA < 0.02];
    [gProgTrack setFrame:CGRectMake(progX, progY, progW, 4 * s)];
    [[gProgTrack layer] setCornerRadius:2 * s];
    double frac = gDuration > 0 ? ZClamp(gElapsed / gDuration, 0, 1) : 0;
    [gProgFill setBackgroundColor:ZIAccent()];
    [gProgFill setAlpha:ctrlA];
    [gProgFill setHidden:ctrlA < 0.02 || gDuration <= 0];
    [gProgFill setFrame:CGRectMake(progX, progY, progW * frac, 4 * s)];
    [[gProgFill layer] setCornerRadius:2 * s];
}

// ---- touch: window hit-tests ONLY the pill / minimal dot ----
@interface ZIslandWindow : UIWindow
@end
@implementation ZIslandWindow
- (id)hitTest:(CGPoint)p withEvent:(id)e {
    BOOL inPill = p.x >= gPad && p.x <= gPad + gW && p.y >= gPad && p.y <= gPad + gH;
    double dotD = 34 * pSizeScale * gMinScale;
    double dotX = gPad + gW + 10 * pSizeScale;
    double dotY = gPad + (gH - dotD) / 2;
    BOOL inDot = gMinScale > 0.4 && p.x >= dotX && p.x <= dotX + dotD &&
                 p.y >= dotY && p.y <= dotY + dotD;
    if (inPill || inDot) return [super hitTest:p withEvent:e];
    return nil; // everything else passes through to the app below
}
@end

@interface ZIslandTicker : NSObject
- (void)tap:(id)g;
- (void)tick:(id)t;
@end
@implementation ZIslandTicker
- (void)tick:(id)t { @try { ZIUpdate(); } @catch (id e) {} }
- (void)tap:(id)g {
    @try {
        double now = ZINow();
        // expanded music: control zones act instead of collapsing
        if (gMode == ZI_EXPANDED && pMusic && (gPlaying || gMusicSession)) {
            CGPoint loc = [(UITapGestureRecognizer *)g locationInView:gPill];
            double s = pSizeScale;
            if (loc.y > gH - 38 * s) {
                double cx = gW / 2, gap = 64 * s;
                ZIHaptic();
                if (loc.x < cx - gap / 2) ZIMediaAction(0);
                else if (loc.x > cx + gap / 2) ZIMediaAction(2);
                else ZIMediaAction(1);
                gManualUntil = now + pAutoCollapse; // stay open
                return;
            }
        }
        if (!pTapExpand && gMode != ZI_ALERT) return;
        ZIHaptic();
        if (gMode == ZI_ALERT) { gAlertUntil = 0; gAlertKind = 0; }
        else if (now < gManualUntil) gManualUntil = 0;
        else gManualUntil = now + pAutoCollapse;
    } @catch (id e) {}
}
@end

static CAShapeLayer *ZIShape(id parent) {
    CAShapeLayer *l = [CAShapeLayer layer];
    [l setFillColor:[[UIColor clearColor] CGColor]];
    [l setStrokeColor:[[UIColor clearColor] CGColor]];
    [l setLineCap:[NSString stringWithUTF8String:"round"]];
    [l setLineJoin:[NSString stringWithUTF8String:"round"]];
    [l setOpacity:0];
    [parent addSublayer:l];
    return l;
}
static UILabel *ZILabel(id parent, CGFloat size, CGFloat weight, id color, NSInteger align) {
    UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 100, 20)];
    [l setTextColor:color];
    [l setFont:[UIFont systemFontOfSize:size weight:weight]];
    [l setTextAlignment:align];
    [l setAdjustsFontSizeToFitWidth:YES];
    [l setMinimumScaleFactor:0.7];
    [l setUserInteractionEnabled:NO];
    [parent addSubview:l];
    return l;
}
static UIView *ZIBox(id parent, id color) {
    UIView *v = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 10)];
    [v setBackgroundColor:color];
    [v setUserInteractionEnabled:NO];
    [[v layer] setMasksToBounds:YES];
    [parent addSubview:v];
    return v;
}

static void ZICreateInner(void);
static void ZICreate(void *ctx) {
    (void)ctx;
    @try { ZICreateInner(); } @catch (id e) { gWindow = nil; }
}
static void ZICreateInner(void) {
    if (gWindow) { ZIUpdate(); return; }
    CGRect scr = [[UIScreen mainScreen] bounds];
    gW = pIdleWidth * pSizeScale; gH = 34 * pSizeScale;
    gWindow = [[ZIslandWindow alloc] initWithFrame:
        CGRectMake(scr.size.width / 2 - gW / 2 - gPad, pPosY - gPad,
                   gW + gPad * 2, gH + gPad * 2)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow];
           if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:10000.0]; // above apps/Lock Screen, pill-sized only
    @try { [gWindow _setSecure:YES]; } @catch (id e) {}
    [gWindow setBackgroundColor:[UIColor clearColor]];
    [gWindow setUserInteractionEnabled:YES];
    UIViewController *vc = [[UIViewController alloc] init];
    gRoot = [[UIView alloc] initWithFrame:CGRectMake(0, 0, gW + gPad * 2, gH + gPad * 2)];
    [gRoot setBackgroundColor:[UIColor clearColor]];
    [vc setView:gRoot];
    [gWindow setRootViewController:vc];

    // shadow carrier (pill itself masks to bounds for content clipping)
    gShadow = [[UIView alloc] initWithFrame:CGRectMake(gPad, gPad, gW, gH)];
    [gShadow setBackgroundColor:[UIColor blackColor]];
    [gShadow setUserInteractionEnabled:NO];
    [[gShadow layer] setShadowColor:[[UIColor blackColor] CGColor]];
    [[gShadow layer] setShadowOpacity:0.35];
    [[gShadow layer] setShadowRadius:14];
    [[gShadow layer] setShadowOffset:CGSizeMake(0, 5)];
    [gRoot addSubview:gShadow];

    gPill = [[UIView alloc] initWithFrame:CGRectMake(gPad, gPad, gW, gH)];
    [gPill setBackgroundColor:[UIColor blackColor]];
    [gPill setUserInteractionEnabled:YES];
    [[gPill layer] setMasksToBounds:YES];
    [[gPill layer] setCornerRadius:gH / 2];
    [gRoot addSubview:gPill];

    gMinShadow = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 10)];
    [gMinShadow setBackgroundColor:[UIColor blackColor]];
    [gMinShadow setUserInteractionEnabled:NO];
    [[gMinShadow layer] setShadowColor:[[UIColor blackColor] CGColor]];
    [[gMinShadow layer] setShadowOpacity:0.35];
    [[gMinShadow layer] setShadowRadius:10];
    [[gMinShadow layer] setShadowOffset:CGSizeMake(0, 4)];
    [gMinShadow setHidden:YES];
    [gRoot addSubview:gMinShadow];
    gMinDot = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 10)];
    [gMinDot setBackgroundColor:[UIColor blackColor]];
    [gMinDot setUserInteractionEnabled:YES];
    [[gMinDot layer] setMasksToBounds:YES];
    [gMinDot setHidden:YES];
    [gRoot addSubview:gMinDot];
    gBoltMin = ZIShape([gMinDot layer]);
    gBattMin = ZIShape([gMinDot layer]);

    gArt = ZIBox(gPill, ZIC(0.98, 0.25, 0.35, 1));
    gCamera = ZIBox(gPill, ZIC(0.07, 0.09, 0.14, 1));
    gLens = ZIBox(gPill, ZIC(0.16, 0.24, 0.42, 1));
    gProgTrack = ZIBox(gPill, ZIC(1, 1, 1, 0.22));
    gProgFill = ZIBox(gPill, ZIAccent());
    gBattTrack = ZIBox(gPill, ZIC(1, 1, 1, 0.22));
    gBattFill = ZIBox(gPill, ZIC(0.2, 0.82, 0.4, 1));
    for (int i = 0; i < 4; i++) gBars[i] = ZIBox(gPill, ZIAccent());

    gTime = ZILabel(gPill, 14, 0.4, [UIColor whiteColor], 0);
    gRight = ZILabel(gPill, 14, 0.4, ZIAccent(), 2);
    gCompactTitle = ZILabel(gPill, 13.5, 0.35, [UIColor whiteColor], 0);
    gTitle = ZILabel(gPill, 17, 0.45, [UIColor whiteColor], 0);
    gSub = ZILabel(gPill, 13.5, 0.3, ZIC(0.62, 0.62, 0.66, 1), 0);
    gBigTime = ZILabel(gPill, 36, 0.35, [UIColor whiteColor], 0);

    gNote = ZIShape([gPill layer]);
    gBolt = ZIShape([gPill layer]);
    gBattGlyph = ZIShape([gPill layer]);
    gPrev = ZIShape([gPill layer]);
    gPlay = ZIShape([gPill layer]);
    gNext = ZIShape([gPill layer]);

    static ZIslandTicker *ticker = nil;
    ticker = [[ZIslandTicker alloc] init];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]
        initWithTarget:ticker action:sel_registerName("tap:")];
    [gPill addGestureRecognizer:tap];
    UITapGestureRecognizer *tapMin = [[UITapGestureRecognizer alloc]
        initWithTarget:ticker action:sel_registerName("tap:")];
    [gMinDot addGestureRecognizer:tapMin];

    [gWindow setHidden:NO];
    ZIUpdate();
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 30.0 target:ticker
                                   selector:sel_registerName("tick:")
                                   userInfo:nil repeats:YES];
}

static void ZIPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    ZILoadPrefs();
    dispatch_async_f(&_dispatch_main_q, 0, ZICreate);
}

__attribute__((constructor))
static void ZIslandInit(void) {
    ZILoadPrefs();
    CFStringRef name = ZIStr("com.ztr.zisland/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                    0, ZIPrefsChanged, name, 0, 4);
    CFRelease(name);
    // delayed creation: never hook SpringBoard launch (crash safety)
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZICreate);
}
