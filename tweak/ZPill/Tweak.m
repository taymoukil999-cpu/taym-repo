void *memcpy(void *, const void *, unsigned long);
// ZPill 1.0 — status-bar smart pill by taym (ZTR)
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
- (long long)longLongValue;
+ (id)numberWithLongLong:(long long)v;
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
@interface CAShapeLayer : CALayer
@end
@interface UIBezierPath : NSObject
+ (id)bezierPathWithArcCenter:(CGPoint)c radius:(CGFloat)r startAngle:(CGFloat)s endAngle:(CGFloat)e clockwise:(BOOL)cw;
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
@interface UIBlurEffect : NSObject
+ (id)effectWithStyle:(NSInteger)s;
@end
@interface UIVisualEffectView : UIView
- (id)initWithEffect:(id)e;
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
void dispatch_after_f(long long when, void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZIStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences (deep Settings, live applied) ----
static BOOL pEnabled = YES, pSeconds = NO, p24h = NO, pChargeAlert = YES;
static BOOL pLowAlert = YES, pMusicPill = YES, pHaptics = YES, pLockScreen = NO;
static int pMode = 0, pBgStyle = 0, pTextColor = 0, pAccent = 1;
static double pWidth = 1.0, pHeight = 34, pPosY = 3, pRadius = 20;
static double pSpeed = 1.0, pBounce = 1.0, pAutoCollapse = 6;
static double pLowThreshold = 20, pCdDay = 1, pCdMonth = 1;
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
    pMode = (int)ZClamp(ZPrefNum("defaultMode", 0), 0, 6);
    pWidth = ZClamp(ZPrefNum("pillWidth", 1.0), 0.7, 1.6);
    pHeight = ZClamp(ZPrefNum("pillHeight", 34), 28, 48);
    pPosY = ZClamp(ZPrefNum("positionY", 3), 0, 60);
    pRadius = ZClamp(ZPrefNum("cornerRadius", 20), 8, 40);
    pSpeed = ZClamp(ZPrefNum("morphSpeed", 1.0), 0.5, 2.0);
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
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

// ---- state ----
static UIWindow *gWindow = nil;
static UIView *gPill = nil, *gBlur = nil, *gDot = nil;
static UILabel *gTitle = nil, *gSub = nil;
static UIView *gBars[4];
static CAShapeLayer *gRingTrack = nil, *gRing = nil;
static int gMode = 0, gTick = 0, gLastSec = -1;
static BOOL gExpanded = NO, gLocked = NO, gWasLocked = NO;
static BOOL gCharging = NO, gWasCharging = NO, gLowArmed = YES, gPlaying = NO;
static double gW = 110, gH = 34, gVW = 0, gVH = 0;
static double gExpandAt = 0, gAlertUntil = 0;
static int gAlertMode = -1;
static long long gUnlocks = 0;
static char gMusicTitle[128] = "";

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
        if ([mc respondsToSelector:sel_registerName("nowPlayingInfo")]) {
            id info = objc_msgSend(mc, sel_registerName("nowPlayingInfo"));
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
- (void)tick:(id)t;
@end
@implementation ZPillHandler
- (void)tap:(id)g {
    ZHaptic();
    gExpanded = !gExpanded;
    gExpandAt = ZNow();
    gAlertUntil = 0;
}
- (void)longPress:(id)g {
    if ([g state] != 1) return;  // began
    ZHaptic();
    gMode = (gMode + 1) % 7;
    ZSaveNum("defaultMode", gMode);
    gLastSec = -1;
}
- (void)tick:(id)t { @try { extern void ZUpdate(void); ZUpdate(); } @catch (id e) {} }
@end

static int ZEffectiveMode(double t) {
    if (t < gAlertUntil && gAlertMode >= 0) return gAlertMode;
    if (pMusicPill && gPlaying && gMode != 3 && !gExpanded) return 3;
    return gMode;
}

void ZUpdate(void) {
    if (!gWindow) return;
    if (!pEnabled) { [gWindow setHidden:YES]; return; }
    [gWindow setHidden:NO];
    gTick++;
    double t = ZNow();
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
                if (gWasLocked && !locked) {
                    gUnlocks++;
                    ZSaveNum("unlockCount", (double)gUnlocks);
                }
                gLocked = locked; gWasLocked = locked;
            }
        } @catch (id e) {}
        ZReadMusic();
    }
    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    NSInteger bst = [dev batteryState];
    float lvl = [dev batteryLevel];
    gCharging = (bst == 2 || bst == 3);
    if (pChargeAlert && gCharging && !gWasCharging) {
        gAlertMode = 2; gAlertUntil = t + 4; gExpanded = YES; gExpandAt = t;
    }
    gWasCharging = gCharging;
    if (pLowAlert && !gCharging && lvl >= 0 && lvl * 100 <= pLowThreshold && gLowArmed) {
        gLowArmed = NO;
        gAlertMode = 2; gAlertUntil = t + 5; gExpanded = YES; gExpandAt = t;
    }
    if (lvl * 100 > pLowThreshold + 5) gLowArmed = YES;
    if (gExpanded && t - gExpandAt > pAutoCollapse && t >= gAlertUntil) gExpanded = NO;

    int mode = ZEffectiveMode(t);
    BOOL expanded = gExpanded || t < gAlertUntil;
    CGRect scr = [[UIScreen mainScreen] bounds];
    double idleW[7] = {108, 156, 122, 176, 156, 136, 146};
    double targetW = expanded ? (scr.size.width - 40 > 330 ? 330 : scr.size.width - 40)
                              : idleW[mode] * pWidth;
    double targetH = expanded ? 148 : pHeight;
    // spring morph
    double dt = 1.0 / 30.0;
    double k = 170 * pSpeed * pSpeed;
    double damp = 2 * 0.72 / pBounce * 13 * pSpeed;
    gVW += ((targetW - gW) * k - gVW * damp) * dt;
    gVH += ((targetH - gH) * k - gVH * damp) * dt;
    gW += gVW * dt; gH += gVH * dt;
    if (gW < 70) gW = 70; if (gH < 26) gH = 26;

    CGFloat pad = 24;
    [gWindow setFrame:CGRectMake(scr.size.width/2 - gW/2 - pad, pPosY - pad,
                                 gW + pad*2, gH + pad*2)];
    [gWindow setWindowLevel:pLockScreen ? 100000.0 : 2500.0];
    @try { [gWindow _setSecure:pLockScreen]; } @catch (id e) {}
    [gPill setFrame:CGRectMake(pad, pad, gW, gH)];
    CGFloat radius = pRadius < gH/2 ? pRadius : gH/2;
    [[gPill layer] setCornerRadius:radius];
    [[gPill layer] setBorderColor:[ZC(1,1,1,0.14) CGColor]];
    [gBlur setFrame:CGRectMake(0, 0, gW, gH)];
    [gBlur setAlpha:pBgStyle == 1 ? 1 : 0];
    [gPill setBackgroundColor:pBgStyle == 1 ? ZC(0,0,0,0.35) : ZC(0,0,0,0.94)];

    // content layout: crossfade by expanded progress
    double prog = ZClamp((gH - pHeight) / (148 - pHeight), 0, 1);
    [gTitle setFrame:CGRectMake(14, expanded ? 16 : 0, gW - 28, expanded ? 44 : gH)];
    [gTitle setFont:[UIFont monospacedDigitSystemFontOfSize:expanded ? 34 : 16 weight:0.6]];
    [gSub setFrame:CGRectMake(14, 66, gW - 28, 30)];
    [gSub setAlpha:prog];
    [gDot setFrame:CGRectMake(12, gH/2 - 4, 8, 8)];
    [gDot setAlpha:expanded ? 0 : 1];
    [gDot setBackgroundColor:ZPalette(pAccent)];

    // battery ring (expanded battery mode)
    BOOL showRing = expanded && mode == 2;
    [gRingTrack setOpacity:showRing ? 1 : 0];
    [gRing setOpacity:showRing ? 1 : 0];
    if (showRing) {
        CGPoint c = CGPointMake(gW - 52, 52);
        UIBezierPath *p = [UIBezierPath bezierPathWithArcCenter:c radius:30
            startAngle:-1.5707963 endAngle:4.712389 clockwise:YES];
        [gRingTrack setPath:[p CGPath]];
        [gRing setPath:[p CGPath]];
        [gRing setStrokeEnd:lvl >= 0 ? lvl : 0];
        [gRing setStrokeColor:[ZPalette(pAccent) CGColor]];
        [gTitle setFrame:CGRectMake(18, 16, gW - 120, 44)];
        [gTitle setTextAlignment:0];
    } else {
        [gTitle setTextAlignment:1];
    }

    // equalizer bars (music)
    BOOL showEq = mode == 3 && gPlaying;
    for (int i = 0; i < 4; i++) {
        double bh = showEq ? 6 + 10 * (0.5 + 0.5 * sin(t * (6 + i * 1.7) + i * 1.3)) : 4;
        CGFloat bx = expanded ? (gW/2 - 26 + i * 14) : (gW - 44 + i * 9);
        CGFloat by = expanded ? 108 : gH/2;
        [gBars[i] setFrame:CGRectMake(bx, by - bh/2, 4, bh)];
        [[gBars[i] layer] setCornerRadius:2];
        [gBars[i] setBackgroundColor:ZPalette(pAccent)];
        [gBars[i] setAlpha:showEq ? 1 : 0];
    }
    if (mode == 3 && !expanded) {
        [gTitle setFrame:CGRectMake(10, 0, gW - 58, gH)];
        [gTitle setTextAlignment:0];
    }

    // text refresh once per second
    time_t now = time(0);
    struct tm *lt = localtime(&now);
    if (lt->tm_sec == gLastSec && !expanded) return;
    if (lt->tm_sec == gLastSec && gTick % 15 != 0) return;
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
            snprintf(buf, sizeof(buf), "%s %d", mons[lt->tm_mon], lt->tm_mday);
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
        default: {
            double gb = ZStorageFreeGB();
            if (gb >= 0) snprintf(buf, sizeof(buf), "%.1f GB free", gb);
            else snprintf(buf, sizeof(buf), "Storage");
            snprintf(sub, sizeof(sub), "free space on this iPhone");
            break;
        }
    }
    [gTitle setText:[NSString stringWithUTF8String:buf]];
    [gTitle setTextColor:ZPalette(pTextColor)];
    [gSub setText:[NSString stringWithUTF8String:sub]];
    [gSub setTextColor:ZC(1,1,1,0.6)];
}

static void ZCreateInner(void);
static void ZCreate(void *ctx) { (void)ctx; @try { ZCreateInner(); } @catch (id e) { gWindow = nil; } }
static void ZCreateInner(void) {
    if (gWindow) return;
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
    [[gPill layer] setShadowRadius:16];
    [[gPill layer] setShadowOffset:CGSizeMake(0, 5)];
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

    for (int i = 0; i < 4; i++) {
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

    [NSTimer scheduledTimerWithTimeInterval:1.0/30.0 target:handler
        selector:sel_registerName("tick:") userInfo:nil repeats:YES];
}

__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zpill/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
