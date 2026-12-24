void *memcpy(void *, const void *, unsigned long);
// ZPill 2.0 — action-driven status-bar smart pill by taym (ZTR)
// The pill responds to real system ACTIONS (volume, charger, music,
// silent switch, unlock, screenshot, Low Power, headphones) with
// Apple Live Activity spring morphs in a priority queue. Only the
// pill itself receives touches; everything else passes through.
// Original Glint-style smart pill: the status bar clock becomes a
// morphy Dynamic Island / Live Activities pill. Tap to expand into a
// card, long-press to cycle modes: Time, Date, Battery ring, Now
// Playing equalizer, Countdown, Unlocks, Storage. Charging and low
// battery pop as Live Activities. Deep live Settings customization.
// Spring physics morph, concentric corners, shadow depth, haptics.
// Small pill-only touch window, never blocks the screen.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <time.h>
#include <string.h>
#include <stdio.h>
#include <math.h>
#include <sys/time.h>
#else
typedef signed char BOOL;
typedef long NSInteger;
typedef unsigned long NSUInteger;
typedef double CGFloat;
typedef struct { CGFloat x, y; } CGPoint;
typedef struct { CGFloat a,b,c,d,tx,ty; } CGAffineTransform;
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
#define NULL ((void *)0)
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
int strcmp(const char *, const char *);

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
- (long long)longLongValue;
+ (id)numberWithLongLong:(long long)v;
@end
@interface NSDictionary : NSObject
- (id)objectForKey:(id)k;
@end
@interface NSNotification : NSObject
- (id)userInfo;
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
- (void)setLineCap:(id)c;
- (void)setStrokeEnd:(CGFloat)e;
- (void)setOpacity:(float)o;
- (void)setShadowColor:(void *)c;
- (void)setShadowOpacity:(float)o;
- (void)setShadowRadius:(CGFloat)r;
- (void)setShadowOffset:(CGSize)s;
@end
@interface CALayer (ZExtra)
- (void)setCornerCurve:(id)c;
@end
@interface CAShapeLayer : CALayer
@end
@interface UIBezierPath : NSObject
+ (id)bezierPath;
+ (id)bezierPathWithArcCenter:(CGPoint)c radius:(CGFloat)r startAngle:(CGFloat)s endAngle:(CGFloat)e clockwise:(BOOL)cw;
+ (id)bezierPathWithRoundedRect:(CGRect)r cornerRadius:(CGFloat)cr;
- (void)moveToPoint:(CGPoint)p;
- (void)addLineToPoint:(CGPoint)p;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
- (void)addCurveToPoint:(CGPoint)p controlPoint1:(CGPoint)c1 controlPoint2:(CGPoint)c2;
- (void)closePath;
- (void *)CGPath;
@end
@interface NSNotificationCenter : NSObject
+ (id)defaultCenter;
- (void)addObserver:(id)o selector:(SEL)s name:(id)n object:(id)obj;
@end
@interface UIView : NSObject
- (id)initWithFrame:(CGRect)f;
- (void)setFrame:(CGRect)f;
- (void)setBackgroundColor:(id)c;
- (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h;
- (void)setAlpha:(CGFloat)a;
- (void)setTransform:(CGAffineTransform)t;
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
@interface UIBlurEffect : NSObject
+ (id)effectWithStyle:(NSInteger)s;
@end
@interface UIVisualEffectView : UIView
- (id)initWithEffect:(id)e;
@end
@interface UIGestureRecognizer : NSObject
- (id)initWithTarget:(id)t action:(SEL)a;
- (void)requireGestureRecognizerToFail:(id)g;
@end
@interface UITapGestureRecognizer : UIGestureRecognizer
@end
@interface UILongPressGestureRecognizer : UIGestureRecognizer
- (void)setMinimumPressDuration:(double)d;
- (NSInteger)state;
@end
@interface UISwipeGestureRecognizer : UIGestureRecognizer
- (void)setDirection:(NSUInteger)d;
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
@interface UIDevice : NSObject
+ (id)currentDevice;
- (void)setBatteryMonitoringEnabled:(BOOL)e;
- (float)batteryLevel;
- (NSInteger)batteryState;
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
void CFPreferencesSetAppValue(CFStringRef key, CFTypeRef value, CFStringRef appID);
unsigned char CFPreferencesAppSynchronize(CFStringRef appID);
void CFRelease(CFTypeRef cf);
const void *CFNotificationCenterGetDarwinNotifyCenter(void);
typedef void (*CFNotificationCallback)(const void *center, void *observer, CFStringRef name, const void *object, const void *userInfo);
void CFNotificationCenterAddObserver(const void *center, const void *observer, CFNotificationCallback callback, CFStringRef name, const void *object, NSInteger suspensionBehavior);
extern void *_dispatch_main_q;
typedef void (*dispatch_function_t)(void *);
long long dispatch_time(long long when, long long delta);
void *dlopen(const char *, int);
void *dlsym(void *, const char *);
void dispatch_async_f(void *queue, void *context, dispatch_function_t work);
void dispatch_after_f(long long when, void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZIStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

static BOOL gCallActive = NO;
static int gMode = 0;
static int gCallState = 0;
static int gLastPrefMode = -1;
// ---- preferences (deep Settings, live applied) ----
static BOOL pEnabled = YES, pSeconds = NO, p24h = NO, pChargeAlert = YES;
static BOOL pLowAlert = YES, pMusicPill = YES, pHaptics = YES, pLockScreen = NO;
static int pMode = 0, pBgStyle = 0, pTextColor = 0, pAccent = 1; // accent #30d158
static double pWidth = 0.87, pHeight = 34, pPosY = 11, pRadius = 39;
static double pSpeed = 0.8, pBounce = 1.0, pAutoCollapse = 6;
static double pLowThreshold = 20, pCdDay = 1, pCdMonth = 1;
// 2.0 action + style settings
static BOOL pActVolume = YES, pActSilent = YES, pActUnlock = YES;
static BOOL pActScreenshot = YES, pActLowPower = YES, pActHeadphones = YES;
static BOOL pActFull = YES, pBorder = YES, pBatteryRing = YES, pSecondsRing = NO;
static BOOL pReduceMotion = NO, pShowDot = YES;
static double pExpandH = 148;
static int pPriority = 0, pIdle = 0, pEqStyle = 0, pDateFormat = 0;
static int pGreeting = 0, pAnimPreset = 0;
static double pActDuration = 2.2, pBorderWidth = 1, pShadow = 0.4;
static double pTextSize = 1.0, pIconSize = 1.0;
// taym Tweak Studio defaults
static double pAlertPulse = 1.0, pPillOpacity = 0.98, pGlassBlur = 32;
static BOOL pScanLine = YES, pBlinkPulse = YES, pUnlockCeleb = YES;
static BOOL pEqOn = YES, pAutoExpand = YES, pSpecular = YES, pNightRed = NO;
static double pTimerMinutes = 5;
static double pPosX = 0; static int pShortcut = 0; static BOOL pClipboard = YES, pLandscapeHide = YES;
static double gJelloAt = 0; static long long gPasteCount = -1;
static BOOL pCallEnabled = YES, pTestCall = NO, pCallDetect = NO, pCallPulse = YES, pCallShake = YES;
static BOOL gTestCallWasOn = NO;
static BOOL gTestWas[4] = {NO,NO,NO,NO};
static int gPendingTest = -1;
static double gTestMusicUntil = 0; // 0 charging 1 music 2 volume 3 timer
static void ZFireTestReaction(int which);
static void ZFireAction(int a);
static void ZStartTestCall(void);
static double ZClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static double ZPrefNum(const char *key, double def) {
    CFStringRef d = ZIStr("com.ztr.zpill"), k = ZIStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    double r = def;
    if (v) { r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v); }
    CFRelease(k); CFRelease(d);
    return r;
}
static void ZSaveNum(const char *key, double val) {
    CFStringRef d = ZIStr("com.ztr.zpill"), k = ZIStr(key);
    NSNumber *n = [NSNumber numberWithLongLong:(long long)val];
    CFPreferencesSetAppValue(k, (__bridge CFTypeRef)n, d);
    CFPreferencesAppSynchronize(d);
    CFRelease(k); CFRelease(d);
}
static void ZLoadPrefs(void) {
    pEnabled = ZPrefNum("enabled", 1) != 0;
    pMode = (int)ZClamp(ZPrefNum("defaultMode", 0), 0, 7);
    if (gLastPrefMode >= 0 && pMode != gLastPrefMode) gMode = pMode;
    gLastPrefMode = pMode;
    pWidth = ZClamp(ZPrefNum("pillWidth", 0.87), 0.7, 1.6);
    pHeight = ZClamp(ZPrefNum("pillHeight", 34), 28, 48);
    pPosY = ZClamp(ZPrefNum("positionY", 11), 0, 60);
    pRadius = ZClamp(ZPrefNum("cornerRadius", 39), 8, 44);
    pSpeed = ZClamp(ZPrefNum("morphSpeed", 0.8), 0.5, 2.0);
    pBounce = ZClamp(ZPrefNum("springBounce", 1.0), 0.4, 2.0);
    pBgStyle = (int)ZClamp(ZPrefNum("bgStyle", 0), 0, 1);
    pTextColor = (int)ZClamp(ZPrefNum("textColor", 0), 0, 4);
    pAccent = (int)ZClamp(ZPrefNum("accentColor", 1), 0, 4);
    pSeconds = ZPrefNum("showSeconds", 0) != 0;
    p24h = ZPrefNum("clock24h", 0) != 0;
    pAutoCollapse = ZClamp(ZPrefNum("autoCollapse", 6), 2, 20);
    pChargeAlert = ZPrefNum("chargingAlert", 1) != 0;
    pLowAlert = ZPrefNum("lowBatteryAlert", 1) != 0;
    pLowThreshold = ZClamp(ZPrefNum("lowThreshold", 20), 5, 50);
    pMusicPill = ZPrefNum("musicPill", 1) != 0;
    pHaptics = ZPrefNum("haptics", 1) != 0;
    pLockScreen = ZPrefNum("showOnLockScreen", 0) != 0;
    pCdDay = ZClamp(ZPrefNum("countdownDay", 1), 1, 31);
    pCdMonth = ZClamp(ZPrefNum("countdownMonth", 1), 1, 12);
    pActVolume = ZPrefNum("actVolume", 1) != 0;
    pActSilent = ZPrefNum("actSilent", 1) != 0;
    pActUnlock = ZPrefNum("actUnlock", 1) != 0;
    pActScreenshot = ZPrefNum("actScreenshot", 1) != 0;
    pActLowPower = ZPrefNum("actLowPower", 1) != 0;
    pActHeadphones = ZPrefNum("actHeadphones", 1) != 0;
    pActFull = ZPrefNum("actFullBattery", 1) != 0;
    pActDuration = ZClamp(ZPrefNum("actionDuration", 2.2), 1, 6);
    pPriority = (int)ZClamp(ZPrefNum("priorityMode", 0), 0, 2);
    pIdle = (int)ZClamp(ZPrefNum("idleBehavior", 0), 0, 2);
    pBgStyle = (int)ZClamp(ZPrefNum("bgStyle", 0), 0, 2); // flat black Apple DI default
    pBorder = ZPrefNum("borderToggle", 0) != 0;
    pBorderWidth = ZClamp(ZPrefNum("borderWidth", 1), 0, 3);
    pShadow = ZClamp(ZPrefNum("shadowIntensity", 0.25), 0, 1);
    pTextSize = ZClamp(ZPrefNum("textSize", 1.0), 0.8, 1.4);
    pIconSize = ZClamp(ZPrefNum("iconSize", 1.0), 0.7, 1.6);
    pEqStyle = (int)ZClamp(ZPrefNum("eqStyle", 0), 0, 1);
    pBatteryRing = ZPrefNum("batteryRing", 1) != 0;
    pSecondsRing = ZPrefNum("secondsRing", 0) != 0;
    pDateFormat = (int)ZClamp(ZPrefNum("dateFormat", 0), 0, 2);
    pGreeting = (int)ZClamp(ZPrefNum("greetingPreset", 0), 0, 3);
    pAnimPreset = (int)ZClamp(ZPrefNum("animPreset", 0), 0, 3);
    pReduceMotion = ZPrefNum("reduceMotion", 0) != 0;
    pAlertPulse = ZClamp(ZPrefNum("alertPulse", 1.0), 0, 2);
    pPillOpacity = ZClamp(ZPrefNum("pillOpacity", 0.98), 0.5, 1);
    pGlassBlur = ZClamp(ZPrefNum("glassBlur", 32), 0, 50);
    pScanLine = ZPrefNum("scanLine", 1) != 0;
    pBlinkPulse = ZPrefNum("blinkPulse", 1) != 0;
    pUnlockCeleb = ZPrefNum("unlockCelebration", 1) != 0;
    pEqOn = ZPrefNum("equalizerOn", 1) != 0;
    pAutoExpand = ZPrefNum("autoExpandAlerts", 1) != 0;
    pSpecular = ZPrefNum("glassSpecular", 1) != 0;
    pNightRed = ZPrefNum("nightRed", 0) != 0;
    pTimerMinutes = ZClamp(ZPrefNum("timerMinutes", 5), 1, 120);
    pShowDot = ZPrefNum("showDot", 1) != 0;
    pCallEnabled = ZPrefNum("callEnabled", 1) != 0;
    if (!pCallEnabled) { if (gCallState) gCallState = 0; gCallActive = NO; }
    pTestCall = ZPrefNum("testCall", 0) != 0;
    pCallDetect = ZPrefNum("realDetection", 0) != 0;
    pCallPulse = ZPrefNum("callPulse", 1) != 0;
    pCallShake = ZPrefNum("callShake", 1) != 0;
    pPosX = ZClamp(ZPrefNum("positionX", 0), -80, 80);
    pShortcut = (int)ZClamp(ZPrefNum("idleShortcut", 0), 0, 2);
    pClipboard = ZPrefNum("clipboardFlash", 1) != 0;
    pLandscapeHide = ZPrefNum("landscapeMinimize", 1) != 0;
    if (ZPrefNum("resetDefaults", 0) != 0) {
        const char *keys[] = {"pillWidth","pillHeight","positionY","positionX","cornerRadius","morphSpeed","springBounce","bgStyle","accentColor","textColor","idleBehavior","animPreset","actVolume","chargingAlert","musicPill","actSilent","actUnlock","actScreenshot","actLowPower","actHeadphones","actFullBattery","lowBatteryAlert","clipboardFlash","actionDuration","priorityMode","pillOpacity","glassBlur","expandedHeight","resetDefaults",0};
        CFStringRef d = ZIStr("com.ztr.zpill");
        for (int i = 0; keys[i]; i++) { CFStringRef k = ZIStr(keys[i]); CFPreferencesSetAppValue(k, 0, d); CFRelease(k); }
        CFPreferencesAppSynchronize(d); CFRelease(d);
        gLastPrefMode = -1; ZLoadPrefs(); return; // apply defaults immediately
    }
    if (pTestCall && !gTestCallWasOn) ZStartTestCall();
    gTestCallWasOn = pTestCall;
    { const char *tk[4] = {"testCharging","testMusic","testVolume","testTimer"};
      for (int i = 0; i < 4; i++) {
          BOOL on = ZPrefNum(tk[i], 0) != 0;
          if (on && !gTestWas[i]) ZFireTestReaction(i);
          gTestWas[i] = on;
      } }
    pExpandH = ZClamp(ZPrefNum("expandedHeight", 148), 84, 160); // Apple expanded range
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}
static void ZCallActiveCb(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; gCallActive = YES;
}
static void ZCallEndedCb(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; gCallActive = NO;
}

// ---- state ----
static UIWindow *gWindow = nil;
static UIView *gPill = nil, *gBlur = nil, *gDot = nil;
static UILabel *gTitle = nil, *gSub = nil;
static UIView *gBars[6];
static CAShapeLayer *gRingTrack = nil, *gRing = nil;
static int gTick = 0, gLastSec = -1;
static BOOL gExpanded = NO, gLocked = NO, gWasLocked = NO;
static BOOL gCharging = NO, gWasCharging = NO, gLowArmed = YES, gPlaying = NO;
static double gW = 110, gH = 34, gVW = 0, gVH = 0;
static double gExpandAt = 0, gAlertUntil = 0;
static int gAlertMode = -1;
static long long gUnlocks = 0;
static char gMusicTitle[128] = "";
static double ZNow(void);
BOOL gWindowReady(void);
// action system: 0 none 1 volume 2 charging 3 unplugged 4 low 5 full
// 6 music 7 silent 8 unlock 9 screenshot 10 lowpower 11 headphones 12 clipboard
static int gAction = 0, gPendingAction = 0;
static double gPendingAt = 0, gLastUnlockAt = 0, gLastShotAt = 0, gCreatedAt = 0;
static double gLastButtonAt = 0, gLockedSince = 0, gLastActionAt[14] = {0};
static int gLastSavedAction = -1;
static BOOL gBattInit = NO, gLowPowerInit = NO, gMusicInit = NO;
static float gPrevBatt = -1;
static double gActionUntil = 0, gVolume = -1, gLastVolume = -1;
static BOOL gWasPlaying = NO, gWasFull = NO, gWasLowPower = NO, gSilentOn = NO;
static char gLastTitle[128] = "";
static CAShapeLayer *gIcon = nil, *gIcon2 = nil, *gSecRing = nil;
static UIView *gLevelTrack = nil, *gLevelFill = nil;
static UIView *gSpecular = nil, *gScan = nil;
static UILabel *gTrail = nil;
static UIView *gBtnPrev = nil, *gBtnPlay = nil, *gBtnNext = nil;
static UIView *gMini = nil, *gMiniDot = nil, *gArt = nil;
static int gDIState = 0; // 0 minimal 1 compact 2 expanded 3 alert
static double gTimerEnd = 0;
static int ZActionPriority(int a) {
    int base[14] = {0, 90, 80, 70, 100, 95, 60, 85, 50, 75, 85, 65, 40, 95};
    int v = (a >= 0 && a < 14) ? base[a] : 0;
    if (pPriority == 1 && a == 1) v = 110;
    if (pPriority == 2 && a == 6) v = 110;
    return v;
}
static void ZFireAction(int a) {
    if (!pEnabled) return;
    double t = ZNow();
    if (a > 0 && a < 14 && a != 1 && t - gLastActionAt[a] < 1.5) return; // duplicate detector debounce
    if (a > 0 && a < 14) gLastActionAt[a] = t;
    if (gAction && t < gActionUntil && a != gAction &&
        ZActionPriority(a) <= ZActionPriority(gAction)) {
        if (ZActionPriority(a) >= ZActionPriority(gPendingAction)) { gPendingAction = a; gPendingAt = t; }
        return;
    }
    gAction = a;
    gActionUntil = t + (a == 2 || a == 4 ? pActDuration + 1.8 : pActDuration);
    gLastSec = -1;
    if (a != gLastSavedAction) { gLastSavedAction = a; ZSaveNum("lastActionCode", a); } // diagnostics, no disk spam
}
static void ZFireTestReaction(int which) {
    extern BOOL gWindowReady(void);
    if (!gWindowReady()) { gPendingTest = which; return; }
    gAction = 0; gActionUntil = 0; gPendingAction = 0; // tests always show, same ZFireAction path as real detectors
    if (which == 0) { gAlertMode = 2; gAlertUntil = ZNow() + 4; ZFireAction(2); }
    else if (which == 1) { snprintf(gMusicTitle, sizeof(gMusicTitle), "Test Song"); gPlaying = YES; gTestMusicUntil = ZNow() + 6; ZFireAction(6); }
    else if (which == 2) { gVolume = 0.65; gLastVolume = 0.65; ZFireAction(1); }
    else if (which == 3) { gMode = 7; gTimerEnd = ZNow() + 90; gExpanded = YES; gExpandAt = ZNow(); }
}
static double ZReadVolume(void) {
    double v = -1;
    @try {
        Class c = objc_getClass("AVSystemController");
        id sc = c ? objc_msgSend((id)c, sel_registerName("sharedAVSystemController")) : nil;
        if (sc && [sc respondsToSelector:sel_registerName("getVolumeForCategory:")]) {
            float (*ffn)(id, SEL, id) = (float (*)(id, SEL, id))objc_msgSend;
            v = ffn(sc, sel_registerName("getVolumeForCategory:"),
                    [NSString stringWithUTF8String:"Audio/Video"]);
        }
    } @catch (id e) {}
    return v;
}

BOOL gWindowReady(void) { return gWindow != nil; }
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
        default: return [UIColor whiteColor];
    }
}
static id ZAccent(void) {
    if (pNightRed) {
        time_t nn = time(0); struct tm *ll = localtime(&nn);
        if (ll->tm_hour >= 22 || ll->tm_hour < 7) return ZC(1, 0.16, 0.12, 1);
    }
    return ZPalette(pAccent);
}
static void ZHaptic(void) {
    if (!pHaptics) return;
    @try {
        Class c = objc_getClass("UIImpactFeedbackGenerator");
        if (!c) return;
        id gen = objc_msgSend(objc_msgSend((id)c, sel_registerName("alloc")),
                              sel_registerName("initWithStyle:"), (NSInteger)1);
        objc_msgSend(gen, sel_registerName("impactOccurred"));
    } @catch (id e) {}
}

// days-from-civil (Howard Hinnant algorithm)
static long ZDaysCivil(int y, int m, int d) {
    y -= m <= 2;
    long era = (y >= 0 ? y : y - 399) / 400;
    unsigned yoe = (unsigned)(y - era * 400);
    unsigned doy = (153 * (m + (m > 2 ? -3 : 9)) + 2) / 5 + d - 1;
    unsigned doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    return era * 146097 + (long)doe - 719468;
}

static void ZReadMusic(void) {
    if (ZNow() < gTestMusicUntil) { gPlaying = YES; return; }
    gPlaying = NO;
    @try {
        Class c = objc_getClass("SBMediaController");
        id mc = c ? objc_msgSend((id)c, sel_registerName("sharedInstance")) : nil;
        if (!mc) return;
        BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
        if ([mc respondsToSelector:sel_registerName("isPlaying")])
            gPlaying = bfn(mc, sel_registerName("isPlaying"));
        else if ([mc respondsToSelector:sel_registerName("_isPlaying")])
            gPlaying = bfn(mc, sel_registerName("_isPlaying"));
        // no nowPlayingApplication fallback: app existing != playing (false music)
        id info = nil;
        if ([mc respondsToSelector:sel_registerName("nowPlayingInfo")])
            info = objc_msgSend(mc, sel_registerName("nowPlayingInfo"));
        else if ([mc respondsToSelector:sel_registerName("_nowPlayingInfo")])
            info = objc_msgSend(mc, sel_registerName("_nowPlayingInfo"));
        if (!info) gMusicTitle[0] = 0;
        if (info) {
            if (info) {
                id title = [info objectForKey:[NSString stringWithUTF8String:"kMRMediaRemoteNowPlayingInfoTitle"]];
                if (!title) title = [info objectForKey:[NSString stringWithUTF8String:"title"]];
                if (title && [title respondsToSelector:sel_registerName("UTF8String")]) {
                    const char *s = [title UTF8String];
                    if (s) snprintf(gMusicTitle, sizeof(gMusicTitle), "%s", s);
                }
            }
        }
    } @catch (id e) {}
}

static double ZStorageFreeGB(void) {
    double gb = -1;
    @try {
        Class c = objc_getClass("NSFileManager");
        id fm = c ? objc_msgSend((id)c, sel_registerName("defaultManager")) : nil;
        if (fm && [fm respondsToSelector:sel_registerName("attributesOfFileSystemForPath:error:")]) {
            id attrs = objc_msgSend(fm, sel_registerName("attributesOfFileSystemForPath:error:"),
                                    [NSString stringWithUTF8String:"/var"], (id)nil);
            id free_ = attrs ? [attrs objectForKey:[NSString stringWithUTF8String:"NSFileSystemFreeSize"]] : nil;
            if (free_) gb = [free_ longLongValue] / 1073741824.0;
        }
    } @catch (id e) {}
    return gb;
}

// ---- ZCall merged into ZPill 3.0: call island states ----
// 0 none, 1 incoming, 2 ongoing compact, 3 ongoing expanded, 4 ended
static double gCallStateAt = 0, gCallConnectedAt = 0, gCallExpandAt = 0;
static BOOL gCallMuted = NO, gCallSpeaker = NO, gCallIsTest = NO;
static char gCaller[96] = "Unknown";
static void *gCTCall = NULL;
static UIView *gCallAvatar = nil, *gCallRing = nil;
static UILabel *gCallInitials = nil, *gCallName = nil, *gCallSub = nil;
static UIView *gBtnDecline = nil, *gBtnAccept = nil, *gBtnMute = nil, *gBtnSpeaker = nil, *gBtnEnd = nil;
static CAShapeLayer *gHandDecline = nil, *gHandAccept = nil, *gHandEnd = nil, *gHandCompact = nil;
static void ZSetCallState(int s) {
    gCallState = s; gCallStateAt = ZNow(); gCallActive = s != 0;
    if (s == 2 && !gCallConnectedAt) gCallConnectedAt = ZNow();
    if (s == 3) gCallExpandAt = ZNow();
    if (s == 0) { gCallConnectedAt = 0; gCallMuted = NO; gCallSpeaker = NO; gCallIsTest = NO; }
}
static void ZStartTestCall(void) {
    if (!gWindow || !pCallEnabled) return;
    snprintf(gCaller, sizeof(gCaller), "taym");
    gCallIsTest = YES; gCallConnectedAt = 0; ZSetCallState(1); ZHaptic();
}
static BOOL ZCallAction(const char *sym) {
    if (!pCallDetect || !gCTCall) return NO;
    @try {
        void *h = dlopen("/System/Library/Frameworks/CoreTelephony.framework/CoreTelephony", 2);
        if (!h) return NO;
        void (*fn)(void *) = (void (*)(void *))dlsym(h, sym);
        if (!fn) return NO;
        fn(gCTCall); return YES;
    } @catch (id e) { return NO; }
}
static void ZCTHandle(void *ctx) {
    (void)ctx; if (!pCallDetect || !pCallEnabled) return;
    @try {
        void *h = dlopen("/System/Library/Frameworks/CoreTelephony.framework/CoreTelephony", 2);
        if (!h) return;
        void *(*getCenter)(void) = (void *(*)(void))dlsym(h, "CTTelephonyCenterGetDefault");
        void *(*copyCalls)(void *) = (void *(*)(void *))dlsym(h, "CTTelephonyCenterCopyCurrentCalls");
        if (!getCenter || !copyCalls) return;
        void *calls = copyCalls(getCenter());
        if (!calls) { if (gCallState && !gCallIsTest) ZSetCallState(4); gCTCall = NULL; return; }
        void *cf = dlopen("/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation", 2);
        long (*countFn)(void *) = cf ? (long (*)(void *))dlsym(cf, "CFArrayGetCount") : 0;
        void *(*atFn)(void *, long) = cf ? (void *(*)(void *, long))dlsym(cf, "CFArrayGetValueAtIndex") : 0;
        if (countFn && atFn && countFn(calls) > 0) {
            gCTCall = atFn(calls, 0);
            void *(*copyAddr)(void *, void *) = (void *(*)(void *, void *))dlsym(h, "CTCallCopyAddress");
            if (copyAddr && gCTCall) {
                void *addr = copyAddr(NULL, gCTCall);
                if (addr) {
                    id a = (__bridge id)addr;
                    if ([a respondsToSelector:sel_registerName("UTF8String")]) {
                        const char *s = [a UTF8String];
                        if (s && s[0]) snprintf(gCaller, sizeof(gCaller), "%s", s);
                    }
                    CFRelease(addr);
                }
            }
            if (!gCallState) { ZSetCallState(1); ZHaptic(); }
        } else if (gCallState && !gCallIsTest) ZSetCallState(4);
        CFRelease(calls); gCTCall = NULL;
    } @catch (id e) {}
}
static void ZCTCallback(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u;
    if (pCallDetect) dispatch_async_f(&_dispatch_main_q, 0, ZCTHandle);
}
static void ZDrawHandset(CAShapeLayer *layer, CGFloat x, CGFloat y, CGFloat s, BOOL flip, id color) {
    double u = s / 24.0, cx = x + s/2, cy = y + s/2;
    UIBezierPath *p = [UIBezierPath bezierPath];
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
    [layer setPath:[p CGPath]];
    [layer setFillColor:[color CGColor]];
    #undef PX
    #undef PY
}
static void ZLayoutCallButton(UIView *btn, CAShapeLayer *hand, CGFloat cx, CGFloat cy, CGFloat d, BOOL flip, id bg) {
    [btn setFrame:CGRectMake(cx - d/2, cy - d/2, d, d)];
    [[btn layer] setCornerRadius:d/2];
    [btn setBackgroundColor:bg];
    if (hand) ZDrawHandset(hand, d*0.26, d*0.26, d*0.48, flip, [UIColor whiteColor]);
}
static void ZLayoutCall(double t) {
    BOOL incoming = gCallState == 1, compact = gCallState == 2;
    BOOL expanded = gCallState == 3, ended = gCallState == 4;
    double ex = ZClamp((gH - 37) / 55.0, 0, 1);
    if (!gCallState) {
        [gCallAvatar setAlpha:0]; [gCallInitials setAlpha:0]; [gCallName setAlpha:0];
        [gCallSub setAlpha:0]; [gCallRing setAlpha:0];
        [gBtnDecline setAlpha:0]; [gBtnAccept setAlpha:0]; [gBtnMute setAlpha:0];
        [gBtnSpeaker setAlpha:0]; [gBtnEnd setAlpha:0]; [gHandCompact setOpacity:0];
        return;
    }
    // hide normal pill content during call
    [gTitle setAlpha:0]; [gSub setAlpha:0]; [gDot setAlpha:0]; [gTrail setAlpha:0];
    [gIcon setOpacity:0]; [gIcon2 setOpacity:0]; [gRing setOpacity:0]; [gRingTrack setOpacity:0];
    for (int i = 0; i < 6; i++) [gBars[i] setAlpha:0];
    CGFloat avD = 44, avX = 16, avY = expanded ? 14 : gH/2 - avD/2;
    [gCallAvatar setFrame:CGRectMake(avX, avY, avD, avD)];
    [[gCallAvatar layer] setCornerRadius:avD/2];
    [gCallAvatar setBackgroundColor:ZPalette(2)];
    [gCallAvatar setAlpha:(incoming || expanded) ? ex : 0];
    [gCallInitials setFrame:CGRectMake(avX, avY, avD, avD)];
    char ini[2] = {gCaller[0] ? gCaller[0] : '?', 0};
    if (ini[0] >= 'a' && ini[0] <= 'z') ini[0] -= 32;
    [gCallInitials setText:[NSString stringWithUTF8String:ini]];
    [gCallInitials setAlpha:[gCallAvatar alpha]];
    double ph = t * 0.8; ph = ph - (int)ph;
    CGFloat rd = avD + ph * 26;
    [gCallRing setFrame:CGRectMake(avX + avD/2 - rd/2, avY + avD/2 - rd/2, rd, rd)];
    [[gCallRing layer] setCornerRadius:rd/2];
    [[gCallRing layer] setBorderColor:[ZC(1,1,1,0.5) CGColor]];
    [gCallRing setAlpha:(incoming && pCallPulse) ? (1 - ph) * 0.32 : 0];
    int secs = gCallConnectedAt ? (int)(t - gCallConnectedAt) : 0;
    char tbuf[32]; snprintf(tbuf, sizeof(tbuf), "%d:%02d", secs / 60, secs % 60);
    CGFloat nameX = avX + avD + 12;
    [gCallName setFrame:ended ? CGRectMake(16, 0, gW - 32, gH)
                               : CGRectMake(nameX, expanded ? 18 : gH/2 - 22, gW - nameX - 126, 26)];
    [gCallName setText:[NSString stringWithUTF8String:ended ? "Call ended" : gCaller]];
    [gCallName setTextAlignment:ended ? 1 : 0];
    [gCallName setAlpha:(incoming || expanded || ended) ? 1 : 0];
    [gCallSub setFrame:CGRectMake(nameX, expanded ? 44 : gH/2 + 3, gW - nameX - 126, 20)];
    [gCallSub setText:[NSString stringWithUTF8String:incoming ? "mobile" : tbuf]];
    [gCallSub setAlpha:(incoming || expanded) ? ex : 0];
    ZLayoutCallButton(gBtnDecline, gHandDecline, gW - 112, gH/2, 52, YES, ZC(1, 0.231, 0.188, 1));
    double pulse = incoming && pCallPulse ? 1 + 0.025 * sin(t * 6) : 1;
    ZLayoutCallButton(gBtnAccept, gHandAccept, gW - 42, gH/2, 52 * pulse, NO, ZC(0.188, 0.82, 0.345, 1));
    [gBtnDecline setAlpha:incoming ? ex : 0];
    [gBtnAccept setAlpha:incoming ? ex : 0];
    [gBtnDecline setUserInteractionEnabled:incoming];
    [gBtnAccept setUserInteractionEnabled:incoming];
    // ongoing compact: green handset + timer + waveform (reuse title/bars)
    ZDrawHandset(gHandCompact, 14, gH/2 - 11, 22, NO, ZC(0.188, 0.82, 0.345, 1));
    [gHandCompact setOpacity:compact ? 1 : 0];
    if (compact) {
        [gTitle setFrame:CGRectMake(44, 0, 74, gH)];
        [gTitle setText:[NSString stringWithUTF8String:tbuf]];
        [gTitle setTextColor:ZC(0.188, 0.82, 0.345, 1)];
        [gTitle setFont:[UIFont monospacedDigitSystemFontOfSize:16 weight:0.6]];
        [gTitle setAlpha:1];
        for (int i = 0; i < 6; i++) {
            double bh = gCallMuted ? 4 : 5 + 11 * (0.5 + 0.5 * sin(t * (7 + i * 1.9) + i * 1.4));
            [gBars[i] setFrame:CGRectMake(gW - 62 + i * 9, gH/2 - bh/2, 4, bh)];
            [[gBars[i] layer] setCornerRadius:2];
            [gBars[i] setBackgroundColor:gCallMuted ? ZC(1,0.4,0.35,1) : ZC(0.188,0.82,0.345,1)];
            [gBars[i] setAlpha:1];
        }
    }
    CGFloat cy = gH - 42;
    ZLayoutCallButton(gBtnMute, NULL, gW/2 - 84, cy, 54, NO, gCallMuted ? [UIColor whiteColor] : ZC(1,1,1,0.18));
    ZLayoutCallButton(gBtnSpeaker, NULL, gW/2, cy, 54, NO, gCallSpeaker ? [UIColor whiteColor] : ZC(1,1,1,0.18));
    ZLayoutCallButton(gBtnEnd, gHandEnd, gW/2 + 84, cy, 54, YES, ZC(1, 0.231, 0.188, 1));
    [gBtnMute setAlpha:expanded ? ex : 0];
    [gBtnSpeaker setAlpha:expanded ? ex : 0];
    [gBtnEnd setAlpha:expanded ? ex : 0];
    [gBtnMute setUserInteractionEnabled:expanded];
    [gBtnSpeaker setUserInteractionEnabled:expanded];
    [gBtnEnd setUserInteractionEnabled:expanded];
}
static UIView *ZMakeCallButton(id handler, SEL action, int handKind) {
    UIView *b = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 52, 52)];
    [[b layer] setMasksToBounds:YES];
    [b setAlpha:0];
    [b addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:handler action:action]];
    if (handKind) {
        CAShapeLayer *hand = [CAShapeLayer layer];
        [[b layer] addSublayer:hand];
        if (handKind == 1) gHandDecline = hand;
        else if (handKind == 2) gHandAccept = hand;
        else gHandEnd = hand;
    }
    [gPill addSubview:b];
    return b;
}
static void ZCreateCallUI(id handler) {
    gCallRing = [[UIView alloc] initWithFrame:CGRectMake(0,0,44,44)];
    [[gCallRing layer] setBorderWidth:2];
    [gCallRing setUserInteractionEnabled:NO]; [gCallRing setAlpha:0];
    [gPill addSubview:gCallRing];
    gCallAvatar = [[UIView alloc] initWithFrame:CGRectMake(16,20,44,44)];
    [gCallAvatar setUserInteractionEnabled:NO]; [gCallAvatar setAlpha:0];
    [gPill addSubview:gCallAvatar];
    gCallInitials = [[UILabel alloc] initWithFrame:CGRectMake(16,20,44,44)];
    [gCallInitials setTextAlignment:1];
    [gCallInitials setTextColor:[UIColor whiteColor]];
    [gCallInitials setFont:[UIFont systemFontOfSize:19 weight:0.6]];
    [gCallInitials setUserInteractionEnabled:NO]; [gCallInitials setAlpha:0];
    [gPill addSubview:gCallInitials];
    gCallName = [[UILabel alloc] initWithFrame:CGRectMake(72,20,120,26)];
    [gCallName setTextColor:[UIColor whiteColor]];
    [gCallName setFont:[UIFont systemFontOfSize:17 weight:0.6]];
    [gCallName setAdjustsFontSizeToFitWidth:YES];
    [gCallName setMinimumScaleFactor:0.6];
    [gCallName setUserInteractionEnabled:NO]; [gCallName setAlpha:0];
    [gPill addSubview:gCallName];
    gCallSub = [[UILabel alloc] initWithFrame:CGRectMake(72,46,120,20)];
    [gCallSub setTextColor:ZC(1,1,1,0.6)];
    [gCallSub setFont:[UIFont systemFontOfSize:13 weight:0.4]];
    [gCallSub setUserInteractionEnabled:NO]; [gCallSub setAlpha:0];
    [gPill addSubview:gCallSub];
    gHandCompact = [CAShapeLayer layer];
    [gHandCompact setOpacity:0];
    [[gPill layer] addSublayer:gHandCompact];
    gBtnDecline = ZMakeCallButton(handler, sel_registerName("tapDecline:"), 1);
    gBtnAccept = ZMakeCallButton(handler, sel_registerName("tapAccept:"), 2);
    gBtnMute = ZMakeCallButton(handler, sel_registerName("tapMute:"), 0);
    gBtnSpeaker = ZMakeCallButton(handler, sel_registerName("tapSpeaker:"), 0);
    gBtnEnd = ZMakeCallButton(handler, sel_registerName("tapEnd:"), 3);
    if (pCallDetect && pCallEnabled) @try {
        void *h = dlopen("/System/Library/Frameworks/CoreTelephony.framework/CoreTelephony", 2);
        if (h) {
            void *(*getCenter)(void) = (void *(*)(void))dlsym(h, "CTTelephonyCenterGetDefault");
            void (*addObs)(void *, void *, CFNotificationCallback, CFStringRef, void *, int) =
                (void (*)(void *, void *, CFNotificationCallback, CFStringRef, void *, int))
                dlsym(h, "CTTelephonyCenterAddObserver");
            if (getCenter && addObs) {
                const char *names[2] = {"kCTCallIdentificationChangeNotification", "kCTCallStatusChangeNotification"};
                for (int i = 0; i < 2; i++) {
                    CFStringRef n = ZIStr(names[i]);
                    addObs(getCenter(), NULL, ZCTCallback, n, NULL, 4);
                    CFRelease(n);
                }
            }
        }
    } @catch (id e) {}
    if (pTestCall) ZStartTestCall();
}

@interface ZPillWindow : UIWindow
@end
@implementation ZPillWindow
- (id)hitTest:(CGPoint)p withEvent:(id)e {
    // only the pill itself receives touches; padding passes through
    CGFloat pad = 24;
    if (p.x >= pad && p.x <= pad + gW && p.y >= pad && p.y <= pad + gH)
        return [super hitTest:p withEvent:e];
    return nil;
}
@end

@interface ZPillHandler : NSObject
- (void)tap:(id)g;
- (void)longPress:(id)g;
- (void)swipeUp:(id)g;
- (void)screenshotTaken:(id)n;
- (void)routeChanged:(id)n;
- (void)batteryChanged:(id)n;
- (void)volumeChanged:(id)n;
- (void)lowPowerChanged:(id)n;
- (void)tick:(id)t;
- (void)tapDecline:(id)g;
- (void)tapAccept:(id)g;
- (void)tapMute:(id)g;
- (void)tapSpeaker:(id)g;
- (void)tapEnd:(id)g;
- (void)tapPrev:(id)g;
- (void)tapPlayPause:(id)g;
- (void)tapNext:(id)g;
@end
@implementation ZPillHandler
- (void)tapDecline:(id)g { gLastButtonAt = ZNow(); ZHaptic(); ZCallAction("CTCallDisconnect"); ZSetCallState(4); }
- (void)tapAccept:(id)g { gLastButtonAt = ZNow(); ZHaptic(); if (ZCallAction("CTCallAnswer") || gCallIsTest) { gCallConnectedAt = ZNow(); ZSetCallState(2); } }
- (void)tapMute:(id)g { gLastButtonAt = ZNow(); ZHaptic(); gCallMuted = !gCallMuted; gCallExpandAt = ZNow(); }
- (void)tapSpeaker:(id)g { gLastButtonAt = ZNow(); ZHaptic(); gCallSpeaker = !gCallSpeaker; gCallExpandAt = ZNow(); }
- (void)tapEnd:(id)g { gLastButtonAt = ZNow(); ZHaptic(); ZCallAction("CTCallDisconnect"); ZSetCallState(4); }
- (void)mediaCmd:(const char *)sel {
    gLastButtonAt = ZNow(); ZHaptic(); gJelloAt = ZNow();
    @try { Class c = objc_getClass("SBMediaController");
        id mc = c ? objc_msgSend((id)c, sel_registerName("sharedInstance")) : nil;
        SEL q = sel_registerName(sel);
        if (mc && [mc respondsToSelector:q]) objc_msgSend(mc, q);
    } @catch (id e) {}
}
- (void)tapPrev:(id)g { [self mediaCmd:"previousTrack"]; }
- (void)tapPlayPause:(id)g { [self mediaCmd:"togglePlayPause"]; }
- (void)tapNext:(id)g { [self mediaCmd:"nextTrack"]; }
- (void)tap:(id)g {
    if (ZNow() - gLastButtonAt < 0.5) return; // button tap also hits pill recognizer
    ZHaptic(); gJelloAt = ZNow();
    if (!gExpanded && !gCallState && pShortcut == 1) {
        @try { Class uc = objc_getClass("NSURL");
            id url = uc ? objc_msgSend((id)uc, sel_registerName("URLWithString:"), [NSString stringWithUTF8String:"music://"]) : nil;
            id app = [UIApplication sharedApplication];
            if (url && [app respondsToSelector:sel_registerName("openURL:options:completionHandler:")])
                objc_msgSend(app, sel_registerName("openURL:options:completionHandler:"), url, (id)nil, (id)nil);
        } @catch (id e) {}
        return;
    }
    if (!gExpanded && !gCallState && pShortcut == 2) {
        @try { Class dc = objc_getClass("AVCaptureDevice");
            id dev = dc ? objc_msgSend((id)dc, sel_registerName("defaultDeviceWithMediaType:"), [NSString stringWithUTF8String:"vide"]) : nil;
            if (dev && [dev respondsToSelector:sel_registerName("hasTorch")]) {
                BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
                if (bfn(dev, sel_registerName("hasTorch")) &&
                    [dev respondsToSelector:sel_registerName("lockForConfiguration:")] &&
                    bfn(dev, sel_registerName("lockForConfiguration:"))) {
                    NSInteger cur = 0;
                    if ([dev respondsToSelector:sel_registerName("torchMode")])
                        cur = (NSInteger)objc_msgSend(dev, sel_registerName("torchMode"));
                    objc_msgSend(dev, sel_registerName("setTorchMode:"), (NSInteger)(cur ? 0 : 1));
                    objc_msgSend(dev, sel_registerName("unlockForConfiguration"));
                }
            }
        } @catch (id e) {}
        return;
    }
    if (gCallState == 2) { ZSetCallState(3); return; }
    if (gCallState == 3) { ZSetCallState(2); return; }
    if (gCallState) return;
    if (gExpanded && gMode == 3) {  // tap expanded music card opens Music app
        @try {
            Class uc = objc_getClass("NSURL");
            id url = uc ? objc_msgSend((id)uc, sel_registerName("URLWithString:"),
                        [NSString stringWithUTF8String:"music://"]) : nil;
            id app = [UIApplication sharedApplication];
            if (url && [app respondsToSelector:sel_registerName("openURL:options:completionHandler:")])
                objc_msgSend(app, sel_registerName("openURL:options:completionHandler:"), url, (id)nil, (id)nil);
        } @catch (id e) {}
    }
    gExpanded = !gExpanded;
    gExpandAt = ZNow();
    gAlertUntil = 0;
}
- (void)longPress:(id)g {
    if ([g state] != 1) return;  // began
    ZHaptic();
    if (gCallState == 2) { ZSetCallState(3); return; }
    if (gCallState == 3) { ZSetCallState(2); return; }
    if (gCallState) return;
    gMode = (gMode + 1) % 8; gExpandAt = ZNow();
    if (gMode == 7) { gTimerEnd = ZNow() + pTimerMinutes * 60; }  // start timer Live Activity
    ZSaveNum("defaultMode", gMode);
    gLastSec = -1;
}
- (void)swipeUp:(id)g { ZHaptic(); gExpanded = NO; gActionUntil = 0; gAction = 0; }
- (void)screenshotTaken:(id)n {
    double t = ZNow();
    if (!pActScreenshot) return;
    if (t - gLastShotAt < 2.0) return;            // debounce duplicates
    if (gLastUnlockAt && t - gLastUnlockAt < 2.0) return; // never on unlock
    if (gLocked) return;
    gLastShotAt = t; ZHaptic(); ZFireAction(9);
}
- (void)routeChanged:(id)n {
    if (!pActHeadphones) return;
    @try { id info = [n userInfo];
        id r = info ? [info objectForKey:[NSString stringWithUTF8String:"AVAudioSessionRouteChangeReasonKey"]] : nil;
        if (r && [r longLongValue] != 1) return; // only new device available, not unplug/override
    } @catch (id e) {}
    ZFireAction(11);
}
- (void)batteryChanged:(id)n {
    @try { UIDevice *d = [UIDevice currentDevice];
        [d setBatteryMonitoringEnabled:YES];
        NSInteger st = [d batteryState];
        BOOL ch = (st == 2 || st == 3);
        if (!gBattInit) { gBattInit = YES; gWasCharging = ch; gWasFull = (st == 3); gCharging = ch; return; }
        if (ch && !gWasCharging && pChargeAlert) { ZFireAction(2); gAlertMode = 2; gAlertUntil = ZNow() + 4; }
        if (!ch && gWasCharging && pChargeAlert) { gAlertUntil = 0; ZFireAction(3); }
        gCharging = ch; gWasCharging = ch;
        if (st == 3 && !gWasFull && pActFull) ZFireAction(5);
        gWasFull = (st == 3);
    } @catch (id e) {}
}
- (void)volumeChanged:(id)n {
    @try { id info = [n userInfo];
        id v = info ? [info objectForKey:[NSString stringWithUTF8String:"AVSystemController_AudioVolumeNotificationParameter"]] : nil;
        if (!v && info) v = [info objectForKey:[NSString stringWithUTF8String:"Volume"]];
        double nv = v ? [v doubleValue] : ZReadVolume();
        if (nv < 0) nv = gVolume >= 0 ? gVolume : 0.5; // still react even if value unreadable
        if (nv >= 0 && pActVolume) { gVolume = nv; gLastVolume = nv; ZFireAction(1); }
    } @catch (id e) {}
}
- (void)lowPowerChanged:(id)n {
    @try { Class pc = objc_getClass("NSProcessInfo");
        id pi = pc ? objc_msgSend((id)pc, sel_registerName("processInfo")) : nil;
        if (pi && [pi respondsToSelector:sel_registerName("isLowPowerModeEnabled")]) {
            BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
            gWasLowPower = bfn(pi, sel_registerName("isLowPowerModeEnabled")); gLowPowerInit = YES;
        } } @catch (id e) {}
    if (pActLowPower) ZFireAction(10);
}
- (void)tick:(id)t { @try { extern void ZUpdate(void); ZUpdate(); } @catch (id e) {} }
@end

static void ZSilentChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u;
    gSilentOn = !gSilentOn;
    if (pActSilent) ZFireAction(7);
}
// drawn vector action icon in a box at (x,y), size s
static void ZDrawIcon(int a, CGFloat x, CGFloat y, CGFloat s, id col) {
    UIBezierPath *p = [UIBezierPath bezierPath];
    UIBezierPath *p2 = [UIBezierPath bezierPath];
    if (a == 1) { // speaker + waves
        [p moveToPoint:CGPointMake(x, y + s*0.38)];
        [p addLineToPoint:CGPointMake(x + s*0.3, y + s*0.38)];
        [p addLineToPoint:CGPointMake(x + s*0.62, y + s*0.12)];
        [p addLineToPoint:CGPointMake(x + s*0.62, y + s*0.88)];
        [p addLineToPoint:CGPointMake(x + s*0.3, y + s*0.62)];
        [p addLineToPoint:CGPointMake(x, y + s*0.62)];
        [p closePath];
        int waves = gVolume <= 0.01 ? 0 : gVolume < 0.4 ? 1 : gVolume < 0.75 ? 2 : 3;
        for (int i = 0; i < waves; i++) {
            CGFloat r = s * (0.22 + i * 0.18);
            UIBezierPath *arc = [UIBezierPath bezierPathWithArcCenter:CGPointMake(x + s*0.62, y + s*0.5)
                radius:r startAngle:-0.9 endAngle:0.9 clockwise:YES];
            (void)arc;
            [p2 moveToPoint:CGPointMake(x + s*0.78 + i*s*0.16, y + s*(0.5 - 0.14 - i*0.1))];
            [p2 addQuadCurveToPoint:CGPointMake(x + s*0.78 + i*s*0.16, y + s*(0.5 + 0.14 + i*0.1))
                       controlPoint:CGPointMake(x + s*0.92 + i*s*0.16, y + s*0.5)];
        }
        [gIcon setFillColor:[col CGColor]];
        [gIcon setStrokeColor:[[UIColor clearColor] CGColor]];
    } else if (a == 2 || a == 5) { // bolt
        [p moveToPoint:CGPointMake(x + s*0.58, y)];
        [p addLineToPoint:CGPointMake(x + s*0.2, y + s*0.58)];
        [p addLineToPoint:CGPointMake(x + s*0.44, y + s*0.58)];
        [p addLineToPoint:CGPointMake(x + s*0.34, y + s)];
        [p addLineToPoint:CGPointMake(x + s*0.82, y + s*0.4)];
        [p addLineToPoint:CGPointMake(x + s*0.56, y + s*0.4)];
        [p closePath];
        [gIcon setFillColor:[col CGColor]];
        [gIcon setStrokeColor:[[UIColor clearColor] CGColor]];
    } else if (a == 7) { // bell + slash
        [p moveToPoint:CGPointMake(x + s*0.5, y + s*0.08)];
        [p addQuadCurveToPoint:CGPointMake(x + s*0.78, y + s*0.62) controlPoint:CGPointMake(x + s*0.8, y + s*0.2)];
        [p addLineToPoint:CGPointMake(x + s*0.86, y + s*0.78)];
        [p addLineToPoint:CGPointMake(x + s*0.14, y + s*0.78)];
        [p addLineToPoint:CGPointMake(x + s*0.22, y + s*0.62)];
        [p addQuadCurveToPoint:CGPointMake(x + s*0.5, y + s*0.08) controlPoint:CGPointMake(x + s*0.2, y + s*0.2)];
        [p2 moveToPoint:CGPointMake(x + s*0.08, y + s*0.92)];
        [p2 addLineToPoint:CGPointMake(x + s*0.92, y + s*0.08)];
        [gIcon setFillColor:[[UIColor clearColor] CGColor]];
        [gIcon setStrokeColor:[col CGColor]];
    } else if (a == 9) { // camera
        UIBezierPath *r = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(x, y + s*0.22, s, s*0.62) cornerRadius:s*0.14];
        p = r;
        UIBezierPath *lens = [UIBezierPath bezierPathWithArcCenter:CGPointMake(x + s*0.5, y + s*0.53)
            radius:s*0.17 startAngle:0 endAngle:6.2831853 clockwise:YES];
        p2 = lens;
        [gIcon setFillColor:[[UIColor clearColor] CGColor]];
        [gIcon setStrokeColor:[col CGColor]];
    } else if (a == 11) { // headphones
        [p moveToPoint:CGPointMake(x + s*0.14, y + s*0.82)];
        [p addLineToPoint:CGPointMake(x + s*0.14, y + s*0.5)];
        [p addQuadCurveToPoint:CGPointMake(x + s*0.86, y + s*0.5) controlPoint:CGPointMake(x + s*0.5, y - s*0.12)];
        [p addLineToPoint:CGPointMake(x + s*0.86, y + s*0.82)];
        [p2 moveToPoint:CGPointMake(x + s*0.14, y + s*0.62)];
        [p2 addLineToPoint:CGPointMake(x + s*0.14, y + s*0.86)];
        [p2 moveToPoint:CGPointMake(x + s*0.86, y + s*0.62)];
        [p2 addLineToPoint:CGPointMake(x + s*0.86, y + s*0.86)];
        [gIcon setFillColor:[[UIColor clearColor] CGColor]];
        [gIcon setStrokeColor:[col CGColor]];
    } else if (a == 10) { // leaf-ish / moon
        [p moveToPoint:CGPointMake(x + s*0.78, y + s*0.14)];
        [p addQuadCurveToPoint:CGPointMake(x + s*0.78, y + s*0.86) controlPoint:CGPointMake(x + s*0.2, y + s*0.5)];
        [p addQuadCurveToPoint:CGPointMake(x + s*0.78, y + s*0.14) controlPoint:CGPointMake(x + s*0.48, y + s*0.5)];
        [gIcon setFillColor:[col CGColor]];
        [gIcon setStrokeColor:[[UIColor clearColor] CGColor]];
    } else if (a == 8) { // Face ID brackets + check
        CGFloat h2 = s * 0.42, arm = s * 0.3;
        CGFloat cx2 = x + s/2, cy2 = y + s/2;
        CGFloat xs[4] = {cx2-h2, cx2+h2, cx2+h2, cx2-h2};
        CGFloat ys[4] = {cy2-h2, cy2-h2, cy2+h2, cy2+h2};
        CGFloat dxs[4] = {1,-1,-1,1}, dys[4] = {1,1,-1,-1};
        for (int i = 0; i < 4; i++) {
            [p moveToPoint:CGPointMake(xs[i] + dxs[i]*arm, ys[i])];
            [p addLineToPoint:CGPointMake(xs[i], ys[i])];
            [p addLineToPoint:CGPointMake(xs[i], ys[i] + dys[i]*arm)];
        }
        [p2 moveToPoint:CGPointMake(cx2 - s*0.18, cy2)];
        [p2 addLineToPoint:CGPointMake(cx2 - s*0.05, cy2 + s*0.14)];
        [p2 addLineToPoint:CGPointMake(cx2 + s*0.2, cy2 - s*0.16)];
        [gIcon setFillColor:[[UIColor clearColor] CGColor]];
        [gIcon setStrokeColor:[col CGColor]];
    } else { // check (unplugged/low)
        [p moveToPoint:CGPointMake(x + s*0.12, y + s*0.55)];
        [p addLineToPoint:CGPointMake(x + s*0.4, y + s*0.82)];
        [p addLineToPoint:CGPointMake(x + s*0.9, y + s*0.2)];
        [gIcon setFillColor:[[UIColor clearColor] CGColor]];
        [gIcon setStrokeColor:[col CGColor]];
    }
    [gIcon setPath:[p CGPath]];
    [gIcon setLineWidth:2.2 * pIconSize];
    [gIcon2 setPath:[p2 CGPath]];
    [gIcon2 setStrokeColor:[col CGColor]];
    [gIcon2 setFillColor:[[UIColor clearColor] CGColor]];
    [gIcon2 setLineWidth:2.2 * pIconSize];
}
static int ZEffectiveMode(double t) {
    if (t < gAlertUntil && gAlertMode >= 0) return gAlertMode;
    if (pMusicPill && gPlaying && gMode != 3 && !gExpanded) return 3;
    return gMode;
}

static BOOL pActMusicCheck(void) {
    if (!gMusicInit) { gMusicInit = YES; gWasPlaying = gPlaying;
        snprintf(gLastTitle, sizeof(gLastTitle), "%s", gMusicTitle); return YES; }
    BOOL titleChanged = gMusicTitle[0] && strcmp(gMusicTitle, gLastTitle) != 0;
    if (gPlaying != gWasPlaying || (gPlaying && titleChanged)) {
        if (pMusicPill) ZFireAction(6);
    }
    gWasPlaying = gPlaying;
    snprintf(gLastTitle, sizeof(gLastTitle), "%s", gMusicTitle);
    return YES;
}
static BOOL inActionPlaceholder(double t) { return gAction && t < gActionUntil; }
void ZUpdate(void) {
    if (!gWindow) return;
    if (!pEnabled) { [gWindow setHidden:YES]; return; }
    if (gCallIsTest && gCallState) {
        double el = ZNow() - gCallStateAt;
        if (gCallState == 1 && el > 4) { gCallConnectedAt = ZNow(); ZSetCallState(2); }
        else if (gCallState == 2 && el > 3) ZSetCallState(3);
        else if (gCallState == 3 && el > 6) ZSetCallState(4);
    }
    if (gCallState == 4 && ZNow() - gCallStateAt > 1.8) ZSetCallState(0);
    if (gCallState == 1 && !gCallIsTest && ZNow() - gCallStateAt > 60) ZSetCallState(4); // missed end detection
    if (gCallState == 3 && !gCallIsTest && ZNow() - gCallExpandAt > pAutoCollapse) ZSetCallState(2);
    [gWindow setHidden:NO];
    gTick++;
    // 3.3.1: detectors + queue run EVERY tick below; only layout is skipped
    // when settled idle (stillness return further down). The old early
    // return here starved volume polling (tick%3) and queue advance.
    if (pClipboard && (gTick % 60) == 0) @try {
        Class pc = objc_getClass("UIPasteboard");
        id pb = pc ? objc_msgSend((id)pc, sel_registerName("generalPasteboard")) : nil;
        if (pb && [pb respondsToSelector:sel_registerName("changeCount")]) {
            long long cc = (long long)objc_msgSend(pb, sel_registerName("changeCount"));
            double ct = ZNow();
            // Clipboard is action 12 "Copied" — NEVER the screenshot action.
            // Pasteboard changeCount often changes around unlock (Handoff sync),
            // which was the false "Screenshot" on unlock. Resync silently then.
            if (gPasteCount >= 0 && cc != gPasteCount && !gLocked &&
                ct - gCreatedAt > 5 && (!gLastUnlockAt || ct - gLastUnlockAt > 3))
                ZFireAction(12);
            gPasteCount = cc;
        }
    } @catch (id e) {}
    double t = ZNow();
    // volume action polling ~10x/sec (buttons)
    if (gTick % 3 == 0) {
        double v = ZReadVolume();
        if (v >= 0) {
            if (gLastVolume >= 0 && pActVolume && (v - gLastVolume > 0.01 || gLastVolume - v > 0.01)) {
                gVolume = v; ZFireAction(1);
            }
            gVolume = v; gLastVolume = v;
        }
    }
    if (gTimerEnd > 0 && t >= gTimerEnd) {
        gTimerEnd = 0; ZFireAction(13);
    }
    // action queue advance
    if (gPendingAction && t - gPendingAt > 6) gPendingAction = 0; // stale, drop
    if (gAction && t >= gActionUntil) {
        gAction = 0;
        if (gPendingAction) { int pa = gPendingAction; gPendingAction = 0; ZFireAction(pa); }
    }
    // lock + unlock counting, ~2x/sec
    if (gTick % 15 == 1) {
        @try {
            Class c = objc_getClass("SBLockScreenManager");
            id agg = c ? objc_msgSend((id)c, sel_registerName("sharedInstance")) : nil;
            if (agg) {
                BOOL (*bfn)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
                BOOL locked = NO;
                if ([agg respondsToSelector:sel_registerName("isUILocked")]) locked = bfn(agg, sel_registerName("isUILocked"));
                if ([agg respondsToSelector:sel_registerName("isLockScreenVisible")]) locked = locked || bfn(agg, sel_registerName("isLockScreenVisible"));
                if (locked && !gWasLocked) gLockedSince = ZNow();
                if (gWasLocked && !locked && ZNow() - gLockedSince > 2) {
                    gUnlocks++;
                    ZSaveNum("unlockCount", (double)gUnlocks);
                    gLastUnlockAt = ZNow();
                    gPasteCount = -1; // resync pasteboard silently, no false alert
                    if (gPendingAction == 9 || gPendingAction == 12) gPendingAction = 0;
                    if (gAction == 9 || gAction == 12) { gAction = 0; gActionUntil = 0; }
                    if (pActUnlock) ZFireAction(8); // greeting/time only
                } else if (gWasLocked && !locked) { gLastUnlockAt = ZNow(); gPasteCount = -1; }
                gLocked = locked; gWasLocked = locked;
            }
        } @catch (id e) {}
        ZReadMusic();
        if (pActMusicCheck()) {}
        // low power mode polling, guarded
        @try {
            Class pc = objc_getClass("NSProcessInfo");
            id pi = pc ? objc_msgSend((id)pc, sel_registerName("processInfo")) : nil;
            if (pi && [pi respondsToSelector:sel_registerName("isLowPowerModeEnabled")]) {
                BOOL (*bfn2)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
                BOOL lp = bfn2(pi, sel_registerName("isLowPowerModeEnabled"));
                if (!gLowPowerInit) { gLowPowerInit = YES; gWasLowPower = lp; }
                else if (lp != gWasLowPower && pActLowPower) ZFireAction(10);
                gWasLowPower = lp;
            }
        } @catch (id e) {}
    }
    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    NSInteger bst = [dev batteryState];
    float lvl = [dev batteryLevel];
    gCharging = (bst == 2 || bst == 3);
    if (!gBattInit) { gBattInit = YES; gWasCharging = gCharging; gWasFull = (bst == 3); gPrevBatt = lvl; }
    if (gCharging && !gWasCharging && gTick > 30) {
        if (pChargeAlert) { ZFireAction(2); gAlertMode = 2; gAlertUntil = t + 4; }
    }
    if (!gCharging && gWasCharging && gTick > 30 && pChargeAlert) { gAlertUntil = 0; ZFireAction(3); }
    gWasCharging = gCharging;
    BOOL full = (bst == 3);
    if (full && !gWasFull && gTick > 30 && pActFull) { ZFireAction(5); gAlertMode = 2; gAlertUntil = t + 4; }
    gWasFull = full;
    if (pLowAlert && !gCharging && lvl >= 0 && gPrevBatt >= 0 &&
        gPrevBatt * 100 > pLowThreshold && lvl * 100 <= pLowThreshold && gLowArmed) {
        gLowArmed = NO;
        ZFireAction(4);
        gAlertMode = 2; gAlertUntil = t + 5;
    }
    if (lvl * 100 > pLowThreshold + 5) gLowArmed = YES;
    if (lvl >= 0) gPrevBatt = lvl;
    if (gExpanded && t - gExpandAt > pAutoCollapse && t >= gAlertUntil) gExpanded = NO;

    // 3.3 idle stillness: settled + nothing active -> do not touch any frame/alpha.
    // Detectors above already ran on poll ticks; notifications fire instantly.
    if (!gCallState && !gExpanded && !inActionPlaceholder(t) && !gPlaying && gTimerEnd == 0 &&
        gVW == 0 && gVH == 0 && t >= gAlertUntil && (gTick % 15) != 0) return;
    int mode = ZEffectiveMode(t);
    BOOL expanded = gExpanded || t < gAlertUntil;
    BOOL inAction = gAction && t < gActionUntil;
    if (inAction && pAutoExpand && (gAction == 2 || gAction == 4 || gAction == 5 || gAction == 13)) { expanded = YES; gExpandAt = t; }
    if (inAction && gAction == 8 && pUnlockCeleb) expanded = YES;
    if (pIdle == 2 && !inAction && !gExpanded) { [gWindow setHidden:YES]; return; }
    CGRect scr = [[UIScreen mainScreen] bounds];
    // 5.0 Apple HIG scaled to 414pt (430-class x0.963): compact 241,
    // expanded 393 wide height 84-160 radius 44 compact height 36.67.
    double expW = scr.size.width - 21; if (expW > 393) expW = 393;
    double expH = pExpandH;
    if (mode == 3) expH = 160; else if (mode == 2 || mode == 7) expH = 120;
    else if (gAction == 8) expH = 84; else if (expH > 132) expH = 132;
    expH = ZClamp(expH, 84, 160);
    double idleW[8] = {126, 168, 150, 212, 168, 150, 158, 176};
    double targetW = expanded ? expW : idleW[mode] * pWidth;
    double targetH = expanded ? expH : (pHeight < 36 ? 36 : pHeight);
    if (inAction && !expanded) {
        targetW = (gAction == 1 ? 241 : gAction == 6 ? 230 : 241) * pWidth;
        targetH = 42;
    }
    gDIState = gCallState ? (gCallState == 2 ? 1 : 2) : expanded ? (inAction ? 3 : 2)
             : (pIdle == 1 && !inAction) ? 0 : 1;
    if (pIdle == 1 && !inAction && !expanded) { targetW = 46; targetH = pHeight; }
    if (pLandscapeHide && scr.size.width > scr.size.height && !gCallState) { expanded = NO; targetW = 46; targetH = 34; }
    if (gCallState == 1) { expanded = YES; targetW = expW; targetH = 84; }
    else if (gCallState == 2) { expanded = NO; targetW = 230; targetH = 37; }
    else if (gCallState == 3) { expanded = YES; targetW = expW; targetH = 144; }
    else if (gCallState == 4) { expanded = NO; targetW = 220; targetH = 42; }
    else if (gCallActive) { expanded = NO; targetW = 46; targetH = 34; }
    // 3.3: NO breathing/pulse. Apple DI is perfectly still; morph only on state change.
    // spring morph
    double dt = 1.0 / 30.0;
    double bounce = pBounce, speed = pSpeed;
    if (pAnimPreset == 1) bounce *= 1.7;          // Bouncy
    if (pAnimPreset == 2) bounce *= 0.45;         // Minimal
    if (pReduceMotion) { bounce = 0.35; speed *= 0.7; }
    // iOS spring response 0.55 damping 0.82; bounce 100% = Apple overshoot
    double zeta = 0.82 / bounce;
    if (zeta > 1.1) zeta = 1.1; if (zeta < 0.42) zeta = 0.42;
    double k = 130.0 * (speed / 0.8) * (speed / 0.8);
    double damp = 2 * zeta * 11.42 * (speed / 0.8);
    gVW += ((targetW - gW) * k - gVW * damp) * dt;
    gVH += ((targetH - gH) * k - gVH * damp) * dt;
    gW += gVW * dt; gH += gVH * dt;
    // settle dead-zone: snap + zero velocity so idle pill is perfectly still
    if (gVW < 6 && gVW > -6 && targetW - gW < 0.6 && gW - targetW < 0.6) { gW = targetW; gVW = 0; }
    if (gVH < 6 && gVH > -6 && targetH - gH < 0.6 && gH - targetH < 0.6) { gH = targetH; gVH = 0; }
    if (!(gW > 0) || gW > scr.size.width) { gW = targetW; gVW = 0; }
    if (!(gH > 0) || gH > 200) { gH = targetH; gVH = 0; }
    if (gW < 37) gW = 37; if (gH < 26) gH = 26;

    CGFloat pad = 24;
    double effY = pPosY + (scr.size.height > 800 ? 34 : 0); // notched safe-area wrap; 6s Plus centered
    double winX = scr.size.width/2 - gW/2 - pad + pPosX;
    if (winX < -pad + 8) winX = -pad + 8;
    if (winX + gW + pad > scr.size.width - 8 + pad) winX = scr.size.width - 8 - gW;
    [gWindow setFrame:CGRectMake(winX, effY - pad,
                                 gW + pad*2, gH + pad*2)];
    [gWindow setWindowLevel:pLockScreen ? 100000.0 : 2500.0];
    @try { [gWindow _setSecure:pLockScreen]; } @catch (id e) {}
    [gPill setFrame:CGRectMake(pad, pad, gW, gH)];
    { BOOL second = !expanded && !gCallState && gPlaying && (gCharging || gTimerEnd > 0 || inAction);
      double morphErr = targetW - gW; if (morphErr < 0) morphErr = -morphErr;
      double goo = ZClamp(1 - morphErr / 60.0, 0, 1);
      [gMini setAlpha:second ? goo : 0];
      double ms = 37 * (0.6 + 0.4 * goo);
      [gMini setFrame:CGRectMake(pad + gW + 8, pad + (gH - ms) / 2, ms, ms)];
      [[gMini layer] setCornerRadius:ms / 2];
      [gMiniDot setFrame:CGRectMake(ms/2 - 4, ms/2 - 4, 8, 8)];
      [[gMiniDot layer] setCornerRadius:4];
      [gMiniDot setBackgroundColor:gCharging ? ZC(0.19,0.82,0.35,1) : ZAccent()];
      BOOL showArt = mode == 3 && !gCallState;
      double as = expanded ? 56 : 28;
      [gArt setAlpha:showArt ? 1 : 0];
      [gArt setFrame:CGRectMake(12, expanded ? 14 : (gH - as) / 2, as, as)];
      [[gArt layer] setCornerRadius:expanded ? 12 : as / 2];
      [gArt setBackgroundColor:ZAccent()]; }
    { double je = ZNow() - gJelloAt;
      double js = (gJelloAt && je < 0.45) ? 1 - 0.05 * sin(je / 0.45 * 3.14159265) : 1;
      CGAffineTransform tr; tr.a = js; tr.b = 0; tr.c = 0; tr.d = 2 - js; tr.tx = 0; tr.ty = 0;
      if (tr.d > 1.05) tr.d = 1.05;
      [gPill setTransform:tr]; }
    CGFloat radius = expanded ? (44 < gH/2 ? 44 : gH/2) : (pRadius < gH/2 ? pRadius : gH/2);
    [[gPill layer] setCornerRadius:radius];
    [[gPill layer] setBorderWidth:pBorder ? pBorderWidth : 0];
    [[gPill layer] setBorderColor:[(pAnimPreset == 3 ? ZAccent() : ZC(1,1,1,0.14)) CGColor]];
    [[gPill layer] setShadowOpacity:(float)pShadow];
    if (pAnimPreset == 3) [[gPill layer] setShadowColor:[ZAccent() CGColor]];
    [gBlur setFrame:CGRectMake(0, 0, gW, gH)];
    [gBlur setAlpha:pBgStyle == 1 ? ZClamp(pGlassBlur / 40.0, 0.15, 1) : 0];
    [gPill setAlpha:pPillOpacity];
    [gSpecular setFrame:CGRectMake(gW * 0.12, 2, gW * 0.76, gH * 0.42)];
    [[gSpecular layer] setCornerRadius:gH * 0.21];
    [gSpecular setAlpha:(pSpecular && pBgStyle == 1) ? 0.09 : 0]; // flat black: no specular
    [gScan setAlpha:0]; // 3.3: no moving scan line (was constant motion)
    // dot alpha set statically below; no blink/breathing
    // compact leading/trailing: trailing mini value
    BOOL showTrail = !expanded && !inAction && pIdle != 1 && (mode == 0 || mode == 2 || mode == 7);
    [gTrail setAlpha:showTrail ? 1 : 0];
    if (showTrail) {
        [gTrail setFrame:CGRectMake(gW - 54, 0, 42, gH)]; // 12pt trailing
        [gTrail setTextColor:ZAccent()];
        char tb[32];
        if (mode == 2) snprintf(tb, sizeof(tb), "%d%%", lvl >= 0 ? (int)(lvl*100+0.5f) : 0);
        else if (mode == 7) { int rem = (int)(gTimerEnd - t); if (rem < 0) rem = 0;
            snprintf(tb, sizeof(tb), "%d:%02d", rem/60, rem%60); }
        else snprintf(tb, sizeof(tb), "%s", gCharging ? "chg" : "");
        [gTrail setText:[NSString stringWithUTF8String:tb]];
        [gTitle setFrame:CGRectMake(14, 0, gW - 70, gH)];
    }
    [gPill setBackgroundColor:pBgStyle == 2 ? ZC(1,1,1,0.96) :
                              pBgStyle == 1 ? ZC(0,0,0,0.35) : ZC(0,0,0,1.0)];

    // content layout: crossfade by expanded progress
    double prog = ZClamp((gH - pHeight) / (pExpandH - pHeight), 0, 1);
    [gTitle setFrame:CGRectMake(12, expanded ? 16 : 0, gW - 24, expanded ? 44 : gH)]; // 12pt leading/trailing
    [gTitle setFont:[UIFont monospacedDigitSystemFontOfSize:(expanded ? 34 : 15) * pTextSize weight:0.6]]; // Apple DI 15 semibold compact
    { double me = targetW - gW; if (me < 0) me = -me;
      double cf = me > 24 ? 0.45 : me > 6 ? 0.75 : 1;
      [gTitle setAlpha:(pIdle == 1 && !inAction && !expanded) ? 0 : cf]; }
    [gSub setFrame:CGRectMake(20, 66, gW - 40, 30)];
    [gSub setAlpha:prog];
    CGFloat dotS = 8 * pIconSize;
    [gDot setFrame:CGRectMake(pIdle == 1 && !inAction && !expanded ? gW/2 - dotS/2 : 12, gH/2 - dotS/2, dotS, dotS)];
    [[gDot layer] setCornerRadius:dotS/2];
    [gDot setAlpha:(expanded || !pShowDot) ? 0 : 1];
    [gDot setBackgroundColor:ZAccent()];

    // battery ring (expanded battery mode)
    BOOL showRing = expanded && (mode == 2 || mode == 7) && pBatteryRing;
    [gRingTrack setOpacity:showRing ? 1 : 0];
    [gRing setOpacity:showRing ? 1 : 0];
    if (showRing) {
        CGPoint c = CGPointMake(gW - 52, 52);
        UIBezierPath *p = [UIBezierPath bezierPathWithArcCenter:c radius:30
            startAngle:-1.5707963 endAngle:4.712389 clockwise:YES];
        [gRingTrack setPath:[p CGPath]];
        [gRing setPath:[p CGPath]];
        double ringVal = mode == 7 ? ZClamp((gTimerEnd - t) / (pTimerMinutes * 60), 0, 1)
                                    : (lvl >= 0 ? lvl : 0);
        [gRing setStrokeEnd:ringVal];
        [gRing setStrokeColor:[ZAccent() CGColor]];
        [gTitle setFrame:CGRectMake(18, 16, gW - 120, 44)];
        [gTitle setTextAlignment:0];
    } else {
        [gTitle setTextAlignment:1];
    }

    // equalizer bars (music)
    BOOL showEq = mode == 3 && gPlaying && pEqOn;
    for (int i = 0; i < 6; i++) {
        double amp = pReduceMotion ? 3 : 10;
        double bh = showEq ? (pEqStyle == 1
            ? 8 + amp * 0.7 * (0.5 + 0.5 * sin(t * 7 - i * 1.1))
            : 6 + amp * (0.5 + 0.5 * sin(t * (6 + i * 1.7) + i * 1.3))) : 4;
        CGFloat bx = expanded ? (gW/2 - 40 + i * 14) : (gW - 58 + i * 9);
        CGFloat by = expanded ? 108 : gH/2;
        [gBars[i] setFrame:CGRectMake(bx, by - bh/2, 4, bh)];
        [[gBars[i] layer] setCornerRadius:2];
        [gBars[i] setBackgroundColor:ZAccent()];
        [gBars[i] setAlpha:showEq ? 1 : 0];
    }
    {
        BOOL showCtl = mode == 3 && expanded && !gCallState;
        UIView *mb[3] = {gBtnPrev, gBtnPlay, gBtnNext};
        for (int i = 0; i < 3; i++) {
            [mb[i] setFrame:CGRectMake(gW/2 - 76 + i * 56, gH - 56, 44, 44)];
            [mb[i] setAlpha:showCtl ? 1 : 0];
            [mb[i] setUserInteractionEnabled:showCtl];
        }
        if (showCtl) [gTitle setFrame:CGRectMake(18, 14, gW - 36, 40)]; // still, no marquee drift
    }
    if (mode == 3 && !expanded) {
        [gTitle setFrame:CGRectMake(48, 0, gW - 106, gH)];
        [gTitle setTextAlignment:0];
    }

    // action icon + volume level bar
    BOOL showIcon = inAction && !expanded;
    [gIcon setOpacity:showIcon ? 1 : 0];
    [gIcon2 setOpacity:showIcon ? 1 : 0];
    if (showIcon) {
        CGFloat is = 24 * pIconSize;
        id icol = gAction == 4 ? ZC(1,0.3,0.28,1) :
                  gAction == 7 ? ZC(1,0.62,0.2,1) :
                  gAction == 10 ? ZC(1,0.8,0.25,1) : ZAccent();
        ZDrawIcon(gAction, 12, gH/2 - is/2, is, icol); // 12 pad + 24 icon
        [gTitle setFrame:CGRectMake(48, 0, gW - 60, gH)];
        [gTitle setTextAlignment:0];
        [gDot setAlpha:0];
    }
    BOOL showLevel = inAction && gAction == 1 && !expanded;
    [gLevelTrack setAlpha:showLevel ? 1 : 0];
    [gLevelFill setAlpha:showLevel ? 1 : 0];
    if (showLevel) {
        [gLevelTrack setFrame:CGRectMake(48, gH - 11, gW - 60, 5)];
        [[gLevelTrack layer] setCornerRadius:2.5];
        double lv = gVolume >= 0 ? gVolume : 0;
        [gLevelFill setFrame:CGRectMake(48, gH - 11, (gW - 60) * lv, 5)];
        [[gLevelFill layer] setCornerRadius:2.5];
        [gLevelFill setBackgroundColor:ZAccent()];
        [gTitle setFrame:CGRectMake(48, -6, gW - 60, gH)];
    }
    // seconds ring around dot (idle time)
    BOOL showSec = pSecondsRing && !expanded && !inAction && mode == 0;
    [gSecRing setOpacity:showSec ? 1 : 0];
    if (showSec) {
        time_t nn = time(0); struct tm *ll = localtime(&nn);
        UIBezierPath *sp = [UIBezierPath bezierPathWithArcCenter:CGPointMake(16, gH/2)
            radius:9 * pIconSize startAngle:-1.5707963 endAngle:4.712389 clockwise:YES];
        [gSecRing setPath:[sp CGPath]];
        [gSecRing setStrokeEnd:ll->tm_sec / 60.0];
        [gSecRing setStrokeColor:[ZAccent() CGColor]];
    }
    // text refresh once per second
    time_t now = time(0);
    struct tm *lt = localtime(&now);
    if (lt->tm_sec == gLastSec && !expanded) { ZLayoutCall(t); return; }
    if (lt->tm_sec == gLastSec && gTick % 15 != 0) { ZLayoutCall(t); return; }
    gLastSec = lt->tm_sec;
    char buf[160], sub[160];
    const char *days[7] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
    const char *mons[12] = {"January","February","March","April","May","June","July","August","September","October","November","December"};
    int hour = p24h ? lt->tm_hour : (lt->tm_hour % 12 ? lt->tm_hour % 12 : 12);
    buf[0] = 0; sub[0] = 0;
    switch (mode) {
        case 0:
            if (pSeconds) snprintf(buf, sizeof(buf), "%d:%02d:%02d", hour, lt->tm_min, lt->tm_sec);
            else snprintf(buf, sizeof(buf), "%d:%02d", hour, lt->tm_min);
            snprintf(sub, sizeof(sub), "%s, %s %d", days[lt->tm_wday], mons[lt->tm_mon], lt->tm_mday);
            break;
        case 1:
            if (pDateFormat == 1) snprintf(buf, sizeof(buf), "%02d/%02d/%d", lt->tm_mday, lt->tm_mon + 1, lt->tm_year + 1900);
            else if (pDateFormat == 2) snprintf(buf, sizeof(buf), "%s %d, %d", mons[lt->tm_mon], lt->tm_mday, lt->tm_year + 1900);
            else snprintf(buf, sizeof(buf), "%s %d", mons[lt->tm_mon], lt->tm_mday);
            snprintf(sub, sizeof(sub), "%s  ·  %d:%02d", days[lt->tm_wday], hour, lt->tm_min);
            break;
        case 2: {
            int pct = lvl >= 0 ? (int)(lvl * 100 + 0.5f) : 0;
            snprintf(buf, sizeof(buf), "%d%%", pct);
            snprintf(sub, sizeof(sub), "%s", bst == 3 ? "Fully Charged" :
                     bst == 2 ? "Charging" : pct <= pLowThreshold ? "Low Battery" : "Battery");
            break;
        }
        case 3:
            snprintf(buf, sizeof(buf), "%s", gMusicTitle[0] ? gMusicTitle : (gPlaying ? "Now Playing" : "Not Playing"));
            snprintf(sub, sizeof(sub), "%s", gPlaying ? "Now Playing" : "Play music to see it here");
            break;
        case 4: {
            long today = ZDaysCivil(lt->tm_year + 1900, lt->tm_mon + 1, lt->tm_mday);
            long target = ZDaysCivil(lt->tm_year + 1900, (int)pCdMonth, (int)pCdDay);
            if (target < today) target = ZDaysCivil(lt->tm_year + 1901, (int)pCdMonth, (int)pCdDay);
            long left = target - today;
            if (left == 0) snprintf(buf, sizeof(buf), "Today!");
            else snprintf(buf, sizeof(buf), "%ld days", left);
            snprintf(sub, sizeof(sub), "until %s %d", mons[(int)pCdMonth - 1], (int)pCdDay);
            break;
        }
        case 5:
            snprintf(buf, sizeof(buf), "%lld unlocks", gUnlocks);
            snprintf(sub, sizeof(sub), "since ZPill was installed");
            break;
        case 7: {
            int rem = (int)(gTimerEnd - t);
            if (rem <= 0) { snprintf(buf, sizeof(buf), "Timer done"); }
            else snprintf(buf, sizeof(buf), "%d:%02d", rem / 60, rem % 60);
            snprintf(sub, sizeof(sub), "Timer  ·  long-press pill to restart");
            break;
        }
        default: {
            double gb = ZStorageFreeGB();
            if (gb >= 0) snprintf(buf, sizeof(buf), "%.1f GB free", gb);
            else snprintf(buf, sizeof(buf), "Storage");
            snprintf(sub, sizeof(sub), "free space on this iPhone");
            break;
        }
    }
    if (inAction && !expanded) {
        int pct2 = lvl >= 0 ? (int)(lvl * 100 + 0.5f) : 0;
        switch (gAction) {
            case 1: snprintf(buf, sizeof(buf), "Volume %d%%", (int)(gVolume * 100 + 0.5)); break;
            case 3: snprintf(buf, sizeof(buf), "Unplugged  %d%%", pct2); break;
            case 6: snprintf(buf, sizeof(buf), "%s", gPlaying ? (gMusicTitle[0] ? gMusicTitle : "Now Playing") : "Paused"); break;
            case 7: snprintf(buf, sizeof(buf), "%s", gSilentOn ? "Silent On" : "Silent Off"); break;
            case 8: {
                const char *gr[4] = {"Hello", "Hi taym", "Welcome back", "Good day"};
                const char *g = gr[pGreeting];
                if (pGreeting == 3) g = lt->tm_hour < 12 ? "Good morning" : lt->tm_hour < 18 ? "Good afternoon" : "Good evening";
                snprintf(buf, sizeof(buf), "%s  %d:%02d", g, hour, lt->tm_min);
                break;
            }
            case 9: snprintf(buf, sizeof(buf), "Screenshot"); break;
            case 12: snprintf(buf, sizeof(buf), "Copied"); break;
            case 13: snprintf(buf, sizeof(buf), "Timer done"); break;
            case 10: snprintf(buf, sizeof(buf), "%s", gWasLowPower ? "Low Power On" : "Low Power Off"); break;
            case 11: snprintf(buf, sizeof(buf), "Audio Connected"); break;
            default: break;
        }
        sub[0] = 0;
    }
    [gTitle setText:[NSString stringWithUTF8String:buf]];
    [gTitle setTextColor:(pBgStyle == 2 && pTextColor == 0) ? ZC(0.05,0.05,0.07,1) : ZPalette(pTextColor)];
    [gSub setText:[NSString stringWithUTF8String:sub]];
    [gSub setTextColor:ZC(1,1,1,0.6)];
    ZLayoutCall(t);
}

static void ZCreateInner(void);
static void ZCreate(void *ctx) { (void)ctx; @try { ZCreateInner(); } @catch (id e) { gWindow = nil; } }
static void ZCreateInner(void) {
    if (gWindow) return;
    gCreatedAt = ZNow();
    ZLoadPrefs();
    gMode = pMode;
    gUnlocks = (long long)ZPrefNum("unlockCount", 0);
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[ZPillWindow alloc] initWithFrame:CGRectMake(screen.size.width/2 - 80, 0, 160, 90)];
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:2500.0];
    [gWindow setBackgroundColor:[UIColor clearColor]];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [gWindow setRootViewController:vc];

    gPill = [[UIView alloc] initWithFrame:CGRectMake(24, 24, 110, 34)];
    [gPill setBackgroundColor:ZC(0,0,0,0.94)];
    [[gPill layer] setMasksToBounds:YES];
    [[gPill layer] setBorderWidth:1];
    [[gPill layer] setShadowColor:[[UIColor blackColor] CGColor]];
    [[gPill layer] setShadowOpacity:0.4];
    [[gPill layer] setShadowRadius:12];
    [[gPill layer] setShadowOffset:CGSizeMake(0, 4)];
    [[vc view] addSubview:gPill];

    gBlur = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:10]];
    [gBlur setUserInteractionEnabled:NO];
    [gBlur setAlpha:0];
    [gPill addSubview:gBlur];

    static ZPillHandler *handler = nil;
    handler = [[ZPillHandler alloc] init];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]
        initWithTarget:handler action:sel_registerName("tap:")];
    [gPill addGestureRecognizer:tap];
    UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc]
        initWithTarget:handler action:sel_registerName("longPress:")];
    [lp setMinimumPressDuration:0.45];
    [gPill addGestureRecognizer:lp];
    UISwipeGestureRecognizer *sw = [[UISwipeGestureRecognizer alloc]
        initWithTarget:handler action:sel_registerName("swipeUp:")];
    [sw setDirection:4];  // up
    [gPill addGestureRecognizer:sw];
    @try { [tap requireGestureRecognizerToFail:lp]; [tap requireGestureRecognizerToFail:sw]; } @catch (id e) {}
    // action event observers (guarded, best-effort)
    @try {
        id nc = [NSNotificationCenter defaultCenter];
        [nc addObserver:handler selector:sel_registerName("screenshotTaken:")
                   name:[NSString stringWithUTF8String:"UIApplicationUserDidTakeScreenshotNotification"] object:nil];
        [nc addObserver:handler selector:sel_registerName("routeChanged:")
                   name:[NSString stringWithUTF8String:"AVAudioSessionRouteChangeNotification"] object:nil];
        [[UIDevice currentDevice] setBatteryMonitoringEnabled:YES];
        [nc addObserver:handler selector:sel_registerName("batteryChanged:")
                   name:[NSString stringWithUTF8String:"UIDeviceBatteryStateDidChangeNotification"] object:nil];
        [nc addObserver:handler selector:sel_registerName("batteryChanged:")
                   name:[NSString stringWithUTF8String:"UIDeviceBatteryLevelDidChangeNotification"] object:nil];
        [nc addObserver:handler selector:sel_registerName("volumeChanged:")
                   name:[NSString stringWithUTF8String:"AVSystemController_SystemVolumeDidChangeNotification"] object:nil];
        [nc addObserver:handler selector:sel_registerName("lowPowerChanged:")
                   name:[NSString stringWithUTF8String:"NSProcessInfoPowerStateDidChangeNotification"] object:nil];
    } @catch (id e) {}
    const char *silentNames[3] = {"com.apple.springboard.ringerstate",
        "com.apple.springboard.silentModeChanged", "com.apple.mediaaccessibility.silentMode"};
    for (int i = 0; i < 3; i++) {
        CFStringRef sn = ZIStr(silentNames[i]);
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZSilentChanged, sn, 0, 4);
        CFRelease(sn);
    }

    gDot = [[UIView alloc] initWithFrame:CGRectMake(12, 13, 8, 8)];
    [[gDot layer] setCornerRadius:4];
    [gDot setUserInteractionEnabled:NO];
    [gPill addSubview:gDot];

    gTitle = [[UILabel alloc] initWithFrame:CGRectMake(14, 0, 82, 34)];
    [gTitle setTextAlignment:1];
    [gTitle setAdjustsFontSizeToFitWidth:YES];
    [gTitle setMinimumScaleFactor:0.6];
    [gTitle setUserInteractionEnabled:NO];
    [gPill addSubview:gTitle];
    gSub = [[UILabel alloc] initWithFrame:CGRectMake(14, 66, 100, 30)];
    [gSub setTextAlignment:1];
    [gSub setFont:[UIFont systemFontOfSize:16 weight:0.4]];
    [gSub setAlpha:0];
    [gSub setUserInteractionEnabled:NO];
    [gPill addSubview:gSub];

    for (int i = 0; i < 6; i++) {
        gBars[i] = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 4, 8)];
        [gBars[i] setUserInteractionEnabled:NO];
        [gBars[i] setAlpha:0];
        [gPill addSubview:gBars[i]];
    }
    gRingTrack = [CAShapeLayer layer];
    [gRingTrack setFillColor:[[UIColor clearColor] CGColor]];
    [gRingTrack setStrokeColor:[ZC(1,1,1,0.16) CGColor]];
    [gRingTrack setLineWidth:7];
    [gRingTrack setOpacity:0];
    [[gPill layer] addSublayer:gRingTrack];
    gRing = [CAShapeLayer layer];
    [gRing setFillColor:[[UIColor clearColor] CGColor]];
    [gRing setLineWidth:7];
    [gRing setLineCap:[NSString stringWithUTF8String:"round"]];
    [gRing setOpacity:0];
    [[gPill layer] addSublayer:gRing];

    gSpecular = [[UIView alloc] initWithFrame:CGRectMake(10, 2, 80, 14)];
    [gSpecular setBackgroundColor:[UIColor whiteColor]];
    [gSpecular setUserInteractionEnabled:NO];
    [gSpecular setAlpha:0.16];
    [gPill addSubview:gSpecular];
    gScan = [[UIView alloc] initWithFrame:CGRectMake(10, 6, 2, 22)];
    [gScan setUserInteractionEnabled:NO];
    [gScan setAlpha:0];
    [gPill addSubview:gScan];
    gTrail = [[UILabel alloc] initWithFrame:CGRectMake(60, 0, 42, 34)];
    [gTrail setTextAlignment:2];
    [gTrail setFont:[UIFont monospacedDigitSystemFontOfSize:13 weight:0.6]];
    [gTrail setUserInteractionEnabled:NO];
    [gTrail setAlpha:0];
    [gPill addSubview:gTrail];
    gIcon = [CAShapeLayer layer];
    [gIcon setLineCap:[NSString stringWithUTF8String:"round"]];
    [gIcon setOpacity:0];
    [[gPill layer] addSublayer:gIcon];
    gIcon2 = [CAShapeLayer layer];
    [gIcon2 setLineCap:[NSString stringWithUTF8String:"round"]];
    [gIcon2 setOpacity:0];
    [[gPill layer] addSublayer:gIcon2];
    gSecRing = [CAShapeLayer layer];
    [gSecRing setFillColor:[[UIColor clearColor] CGColor]];
    [gSecRing setLineWidth:2.5];
    [gSecRing setLineCap:[NSString stringWithUTF8String:"round"]];
    [gSecRing setOpacity:0];
    [[gPill layer] addSublayer:gSecRing];
    gLevelTrack = [[UIView alloc] initWithFrame:CGRectMake(52, 30, 100, 5)];
    [gLevelTrack setBackgroundColor:ZC(1,1,1,0.2)];
    [gLevelTrack setUserInteractionEnabled:NO];
    [gLevelTrack setAlpha:0];
    [gPill addSubview:gLevelTrack];
    gLevelFill = [[UIView alloc] initWithFrame:CGRectMake(52, 30, 50, 5)];
    [gLevelFill setUserInteractionEnabled:NO];
    [gLevelFill setAlpha:0];
    [gPill addSubview:gLevelFill];

    {
        const char *acts[3] = {"tapPrev:", "tapPlayPause:", "tapNext:"};
        UIView *made[3];
        for (int i = 0; i < 3; i++) {
            made[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,44,44)];
            [[made[i] layer] setCornerRadius:22];
            [made[i] setBackgroundColor:ZC(1,1,1,0.14)];
            [made[i] setAlpha:0];
            [made[i] addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:handler action:sel_registerName(acts[i])]];
            [gPill addSubview:made[i]];
        }
        gBtnPrev = made[0]; gBtnPlay = made[1]; gBtnNext = made[2];
    }
    gMini = [[UIView alloc] initWithFrame:CGRectMake(0,0,37,37)];
    [gMini setBackgroundColor:ZC(0,0,0,1)];
    [gMini setUserInteractionEnabled:NO]; [gMini setAlpha:0];
    [[vc view] addSubview:gMini];
    gMiniDot = [[UIView alloc] initWithFrame:CGRectMake(14,14,8,8)];
    [gMiniDot setUserInteractionEnabled:NO]; [gMini addSubview:gMiniDot];
    gArt = [[UIView alloc] initWithFrame:CGRectMake(12,4,28,28)];
    [gArt setUserInteractionEnabled:NO]; [gArt setAlpha:0];
    [gPill addSubview:gArt];
    ZCreateCallUI(handler);
    @try { [[gPill layer] setCornerCurve:[NSString stringWithUTF8String:"continuous"]]; } @catch (id e) {}
    if (gPendingTest >= 0) { int pt = gPendingTest; gPendingTest = -1; ZFireTestReaction(pt); }
    [NSTimer scheduledTimerWithTimeInterval:1.0/30.0 target:handler
        selector:sel_registerName("tick:") userInfo:nil repeats:YES];
}

__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zpill/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    CFStringRef ca = ZIStr("com.ztr.zcall/active");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZCallActiveCb, ca, 0, 4);
    CFRelease(ca);
    CFStringRef ce = ZIStr("com.ztr.zcall/ended");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZCallEndedCb, ce, 0, 4);
    CFRelease(ce);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
