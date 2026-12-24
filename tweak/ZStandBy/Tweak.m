void *memcpy(void *, const void *, unsigned long);
// ZStandBy 4.0 — real iOS StandBy-style clock by taym (ZTR)
// Forced-landscape full-screen StandBy when charging + locked:
// huge digital clock, date, week dots, glass widget card with an
// animated battery ring, a smooth seconds ring and a drawn bolt.
// Springy appear, minute flip, breathing glow, burn-in drift,
// red night mode. Touch pass-through, lockscreen only.
// Plain Objective-C, no Logos: builds with Theos or clang + ld64.lld.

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
double sin(double);
double cos(double);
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
- (void)setBounds:(CGRect)f;
- (void)setCenter:(CGPoint)p;
- (void)setTransform:(CGAffineTransform)t;
- (void)setBackgroundColor:(id)c;
- (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h;
- (BOOL)isHidden;
- (void)setAlpha:(CGFloat)a;
- (void)addSubview:(id)v;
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
+ (id)monospacedDigitSystemFontOfSize:(CGFloat)s weight:(CGFloat)w;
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
- (NSInteger)batteryState; // 0 unknown, 1 unplugged, 2 charging, 3 full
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
static CFStringRef ZIStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

static BOOL gEnabled = YES, gNightMode = YES, gDrift = YES, gSecRing = YES;
static BOOL gTimeToFull = YES, gWeekDots = YES, gChargingOnly = YES;
static double gClockScale = 1, gDriftAmt = 4, gNightStart = 22, gNightEnd = 7;
static int gRingColor = 0;
static double ZPrefD(const char *key, double def, double lo, double hi) {
    CFStringRef d = ZIStr("com.ztr.zstandby"), k = ZIStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d); double r = def;
    if (v) { r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v); }
    CFRelease(k); CFRelease(d);
    return r < lo ? lo : (r > hi ? hi : r);
}
static void ZLoadPrefs(void) {
    gEnabled = ZPrefD("enabled", 1, 0, 1) > 0.5;
    gNightMode = ZPrefD("nightMode", 1, 0, 1) > 0.5;
    gDrift = ZPrefD("drift", 1, 0, 1) > 0.5;
    gSecRing = ZPrefD("secondsRing", 1, 0, 1) > 0.5;
    gTimeToFull = ZPrefD("timeToFull", 1, 0, 1) > 0.5;
    gWeekDots = ZPrefD("weekDots", 1, 0, 1) > 0.5;
    gChargingOnly = ZPrefD("chargingOnly", 1, 0, 1) > 0.5;
    gClockScale = ZPrefD("clockSize", 1, 0.7, 1.25);
    gDriftAmt = ZPrefD("driftAmount", 4, 0, 10);
    gNightStart = ZPrefD("nightStart", 22, 18, 23);
    gNightEnd = ZPrefD("nightEnd", 7, 4, 10);
    gRingColor = (int)ZPrefD("ringColor", 0, 0, 4);
}
static void ZPrefsChanged(const void *c, void *o, CFStringRef n, const void *ob, const void *u) {
    (void)c;(void)o;(void)n;(void)ob;(void)u; ZLoadPrefs();
}

static UIWindow *gWindow = nil;
static UIView *gContainer = nil;   // forced-landscape coordinate space
static UIView *gInner = nil;       // appear scale / alpha / drift
static UIView *gCard = nil;
static UILabel *gTime = nil, *gDate = nil, *gSec = nil;
static UILabel *gPct = nil, *gCharge = nil, *gBattTitle = nil, *gFull = nil;
static UIView *gDots[7];
static UILabel *gDotLabels[7];
static CAShapeLayer *gRingTrack = nil, *gRingBatt = nil;
static CAShapeLayer *gRingSecTrack = nil, *gRingSec = nil, *gBolt = nil;
static BOOL gLocked = NO, gWasVisible = NO, gNight = NO;
static CGFloat gLW = 0, gLH = 0;         // landscape width / height
static double gAppear = 0, gFlip = 0, gRingShown = 0;
static int gLastMin = -1, gLastSec = -1, gTick = 0;
static double gChgStartLvl = -1; static long gChgStartTime = 0;
static CGPoint gTimeCenter;

static id ZColor(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static id ZPrimary(void) { return gNight ? ZColor(1, 0.23, 0.19, 1) : [UIColor whiteColor]; }
static id ZAccent(void) {
    if (gNight) return ZColor(1, 0.35, 0.25, 1);
    switch (gRingColor) {
        case 1: return ZColor(0.04, 0.52, 1, 1);
        case 2: return ZColor(1, 0.8, 0.25, 1);
        case 3: return ZColor(1, 0.45, 0.75, 1);
        case 4: return [UIColor whiteColor];
        default: return ZColor(0.2, 0.82, 0.4, 1);
    }
}

static CAShapeLayer *ZRing(CGPoint c, CGFloat radius, CGFloat width, id color, CGFloat alpha) {
    CAShapeLayer *l = [CAShapeLayer layer];
    UIBezierPath *p = [UIBezierPath bezierPathWithArcCenter:c radius:radius
        startAngle:-1.5707963 endAngle:4.712389 clockwise:YES];
    [l setPath:[p CGPath]];
    [l setFillColor:[[UIColor clearColor] CGColor]];
    [l setStrokeColor:[ZColor(1,1,1,1) CGColor]];
    (void)color; (void)alpha;
    [l setLineWidth:width];
    [l setLineCap:[NSString stringWithUTF8String:"round"]];
    return l;
}

static void ZLayout(CGFloat LW, CGFloat LH) {
    gLW = LW; gLH = LH;
    [gInner setBounds:CGRectMake(0, 0, LW, LH)];
    CGFloat cardW = LW * 0.33, cardH = LH * 0.68;
    CGFloat cardX = LW - cardW - 36, cardY = (LH - cardH) / 2;
    [gCard setFrame:CGRectMake(cardX, cardY, cardW, cardH)];
    [[gCard layer] setCornerRadius:30];
    [[gCard layer] setBorderWidth:1];

    CGFloat leftW = cardX - 70;
    [gDate setFrame:CGRectMake(40, LH/2 - 152, leftW, 34)];
    [gDate setFont:[UIFont systemFontOfSize:24 weight:0.45]];
    [gTime setFrame:CGRectMake(34, LH/2 - 122, leftW + 10, 170)];
    [gTime setFont:[UIFont monospacedDigitSystemFontOfSize:138 weight:0.62]];
    gTimeCenter = CGPointMake(34 + (leftW + 10)/2, LH/2 - 122 + 85);
    [gSec setFrame:CGRectMake(42, LH/2 + 52, leftW, 30)];
    [gSec setFont:[UIFont monospacedDigitSystemFontOfSize:20 weight:0.4]];

    // week dots row
    CGFloat dot = 36, gap = 10, rowW = 7*dot + 6*gap;
    CGFloat dx = 42, dy = LH/2 + 96;
    (void)rowW;
    for (int i = 0; i < 7; i++) {
        [gDots[i] setFrame:CGRectMake(dx + i*(dot+gap), dy, dot, dot)];
        [[gDots[i] layer] setCornerRadius:dot/2];
        [gDotLabels[i] setFrame:CGRectMake(0, 6, dot, 24)];
    }

    // rings inside card
    CGPoint c = CGPointMake(cardW/2, cardH * 0.45);
    CGFloat rBatt = cardH * 0.245, rSec = rBatt + 16;
    CAShapeLayer *rings[4] = {gRingSecTrack, gRingSec, gRingTrack, gRingBatt};
    CGFloat radii[4] = {rSec, rSec, rBatt, rBatt};
    for (int i = 0; i < 4; i++) {
        UIBezierPath *p = [UIBezierPath bezierPathWithArcCenter:c radius:radii[i]
            startAngle:-1.5707963 endAngle:4.712389 clockwise:YES];
        [rings[i] setPath:[p CGPath]];
        [rings[i] setFrame:CGRectMake(0, 0, cardW, cardH)];
    }
    // bolt polygon above the percentage
    UIBezierPath *bolt = [UIBezierPath bezierPath];
    [bolt moveToPoint:CGPointMake(c.x + 7, c.y - 52)];
    [bolt addLineToPoint:CGPointMake(c.x - 13, c.y - 14)];
    [bolt addLineToPoint:CGPointMake(c.x - 2, c.y - 14)];
    [bolt addLineToPoint:CGPointMake(c.x - 7, c.y + 8)];
    [bolt addLineToPoint:CGPointMake(c.x + 15, c.y - 28)];
    [bolt addLineToPoint:CGPointMake(c.x + 3, c.y - 28)];
    [bolt closePath];
    [gBolt setPath:[bolt CGPath]];
    [gBolt setFrame:CGRectMake(0, 0, cardW, cardH)];

    [gBattTitle setFrame:CGRectMake(0, 16, cardW, 22)];
    [gPct setFrame:CGRectMake(0, c.y + 12, cardW, 52)];
    [gPct setFont:[UIFont monospacedDigitSystemFontOfSize:40 weight:0.6]];
    [gCharge setFrame:CGRectMake(0, cardH - 74, cardW, 28)];
    [gFull setFrame:CGRectMake(0, cardH - 44, cardW, 24)];
}

static void ZApplyColors(void) {
    [gTime setTextColor:ZPrimary()];
    [gDate setTextColor:gNight ? ZColor(1,0.45,0.4,1) : ZColor(1,1,1,0.75)];
    [gSec setTextColor:gNight ? ZColor(1,0.45,0.4,0.9) : ZColor(1,1,1,0.55)];
    [gPct setTextColor:ZPrimary()];
    [gCharge setTextColor:ZAccent()];
    [gFull setTextColor:gNight ? ZColor(1,0.5,0.45,0.85) : ZColor(1,1,1,0.6)];
    [gBattTitle setTextColor:gNight ? ZColor(1,0.45,0.4,0.8) : ZColor(1,1,1,0.45)];
    [gCard setBackgroundColor:gNight ? ZColor(1,0.15,0.1,0.07) : ZColor(1,1,1,0.07)];
    [[gCard layer] setBorderColor:[(gNight ? ZColor(1,0.3,0.25,0.25) : ZColor(1,1,1,0.14)) CGColor]];
    [gRingTrack setStrokeColor:[(gNight ? ZColor(1,0.25,0.2,0.18) : ZColor(1,1,1,0.14)) CGColor]];
    [gRingBatt setStrokeColor:[ZAccent() CGColor]];
    [gRingBatt setShadowColor:[ZAccent() CGColor]];
    [gRingSecTrack setStrokeColor:[(gNight ? ZColor(1,0.25,0.2,0.12) : ZColor(1,1,1,0.08)) CGColor]];
    [gRingSec setStrokeColor:[(gNight ? ZColor(1,0.5,0.42,0.95) : ZColor(1,1,1,0.85)) CGColor]];
    [gBolt setFillColor:[(gNight ? ZColor(1,0.4,0.3,1) : ZColor(1,0.84,0.25,1)) CGColor]];
}

static void ZUpdate(void) {
    if (!gWindow) return;
    gTick++;
    if (gTick % 10 == 1) {  // lock check twice a second is plenty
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
    UIDevice *dev = [UIDevice currentDevice];
    [dev setBatteryMonitoringEnabled:YES];
    NSInteger bst = [dev batteryState];
    BOOL charging = (bst == 2 || bst == 3);
    BOOL visible = gEnabled && (charging || !gChargingOnly) && gLocked;
    [gWindow setHidden:!visible];
    if (!visible) { gWasVisible = NO; return; }
    if (!gWasVisible) { gWasVisible = YES; gAppear = 0; gRingShown = 0; }

    CGRect scr = [[UIScreen mainScreen] bounds];
    CGFloat W = scr.size.width, H = scr.size.height;
    [gWindow setFrame:CGRectMake(0, 0, W, H)];
    CGFloat LW = W > H ? W : H, LH = W > H ? H : W;
    // FORCE LANDSCAPE: content always lives in landscape coordinates;
    // in portrait the whole container is rotated 90 degrees.
    [gContainer setBounds:CGRectMake(0, 0, LW, LH)];
    [gContainer setCenter:CGPointMake(W/2, H/2)];
    CGAffineTransform t;
    if (W > H) { t.a=1; t.b=0; t.c=0; t.d=1; }
    else       { t.a=0; t.b=1; t.c=-1; t.d=0; }  // rotate +90
    t.tx = 0; t.ty = 0;
    [gContainer setTransform:t];
    if (LW != gLW || LH != gLH) ZLayout(LW, LH);

    struct timeval tv; gettimeofday(&tv, 0);
    time_t now = (time_t)tv.tv_sec;
    struct tm *lt = localtime(&now);
    double frac = lt->tm_sec + tv.tv_usec / 1000000.0;
    BOOL night = gNightMode && (lt->tm_hour >= (int)gNightStart || lt->tm_hour < (int)gNightEnd);
    static int lastRingColor = -1;
    if (night != gNight || gRingColor != lastRingColor) { gNight = night; lastRingColor = gRingColor; ZApplyColors(); }

    if (lt->tm_sec != gLastSec) {
        gLastSec = lt->tm_sec;
        char buf[96];
        snprintf(buf, sizeof(buf), "%d:%02d", lt->tm_hour % 12 ? lt->tm_hour % 12 : 12, lt->tm_min);
        [gTime setText:[NSString stringWithUTF8String:buf]];
        [gTime setFont:[UIFont monospacedDigitSystemFontOfSize:138 * gClockScale weight:0.62]];
        const char *days[7] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
        const char *mons[12] = {"January","February","March","April","May","June","July","August","September","October","November","December"};
        snprintf(buf, sizeof(buf), "%s, %s %d", days[lt->tm_wday], mons[lt->tm_mon], lt->tm_mday);
        [gDate setText:[NSString stringWithUTF8String:buf]];
        snprintf(buf, sizeof(buf), "%02d sec   %s", lt->tm_sec, lt->tm_hour < 12 ? "AM" : "PM");
        [gSec setText:[NSString stringWithUTF8String:buf]];
        // week dots: Monday-first, today highlighted
        const char *letters[7] = {"M","T","W","T","F","S","S"};
        int today = (lt->tm_wday + 6) % 7;
        for (int i = 0; i < 7; i++) {
            [gDots[i] setHidden:!gWeekDots];
            [gDotLabels[i] setHidden:!gWeekDots];
            BOOL isToday = (i == today);
            [gDots[i] setBackgroundColor:isToday ? ZPrimary()
                : (gNight ? ZColor(1,0.2,0.15,0.16) : ZColor(1,1,1,0.12))];
            [gDotLabels[i] setText:[NSString stringWithUTF8String:letters[i]]];
            [gDotLabels[i] setTextColor:isToday
                ? (gNight ? [UIColor blackColor] : [UIColor blackColor])
                : (gNight ? ZColor(1,0.5,0.45,0.9) : ZColor(1,1,1,0.6))];
        }
        float lvl = [dev batteryLevel];
        if (lvl >= 0) {
            int pct = (int)(lvl * 100 + 0.5f);
            snprintf(buf, sizeof(buf), "%d%%", pct);
            [gPct setText:[NSString stringWithUTF8String:buf]];
            [gCharge setText:[NSString stringWithUTF8String:(bst == 3 ? "Fully Charged" : "Charging")]];
            [gFull setHidden:!gTimeToFull];
            if (bst == 3 || pct >= 100) {
                [gFull setText:[NSString stringWithUTF8String:"Battery full"]];
                gChgStartLvl = -1;
            } else {
                long nowS = (long)time(0);
                if (gChgStartLvl < 0 || lvl < gChgStartLvl) { gChgStartLvl = lvl; gChgStartTime = nowS; }
                double elapsedMin = (nowS - gChgStartTime) / 60.0;
                double rate = 0.009; // typical ~0.9%/min until measured
                if (elapsedMin > 2 && lvl - gChgStartLvl >= 0.01)
                    rate = (lvl - gChgStartLvl) / elapsedMin; // real measured rate
                int remain = (int)((1.0 - lvl) / rate + 0.5);
                if (remain >= 60) snprintf(buf, sizeof(buf), "Full in ~%dh %02dm", remain/60, remain%60);
                else snprintf(buf, sizeof(buf), "Full in ~%d min", remain);
                [gFull setText:[NSString stringWithUTF8String:buf]];
            }
        }
        if (lt->tm_min != gLastMin) { if (gLastMin != -1) gFlip = 1; gLastMin = lt->tm_min; }
    }

    // ---- animations (10 fps, battery friendly) ----
    gAppear += (1 - gAppear) * 0.10;                    // springy appear
    double ease = 1 - (1 - gAppear) * (1 - gAppear);
    double driftX = gDrift ? sin(tv.tv_sec / 47.0) * gDriftAmt : 0;
    double driftY = gDrift ? cos(tv.tv_sec / 61.0) * gDriftAmt * 0.75 : 0;
    [gInner setAlpha:ease];
    [gInner setCenter:CGPointMake(LW/2 + driftX, LH/2 + driftY)];
    CGFloat scale = 0.94 + 0.06 * ease;
    CGAffineTransform st; st.a = scale; st.b = 0; st.c = 0; st.d = scale; st.tx = 0; st.ty = 0;
    [gInner setTransform:st];

    gFlip *= 0.82;                                       // minute flip
    [gTime setCenter:CGPointMake(gTimeCenter.x, gTimeCenter.y - 14 * gFlip)];
    [gTime setAlpha:1 - 0.45 * gFlip];
    [gSec setAlpha:0.65 + 0.35 * sin(frac * 3.14159265)]; // breathing seconds

    float lvl = [dev batteryLevel];
    double target = lvl >= 0 ? lvl : 0;
    gRingShown += (target - gRingShown) * 0.07;          // smooth battery ring
    [gRingBatt setStrokeEnd:gRingShown];
    [gRingSec setOpacity:gSecRing ? 1 : 0];
    [gRingSecTrack setOpacity:gSecRing ? 1 : 0];
    [gRingSec setStrokeEnd:frac / 60.0];                 // smooth seconds sweep
    [gRingBatt setShadowOpacity:(float)(0.45 + 0.3 * sin(frac * 3.14159265))]; // glow pulse
}

@interface ZStandByTicker : NSObject
- (void)tick:(id)t;
@end
@implementation ZStandByTicker
- (void)tick:(id)t { @try { ZUpdate(); } @catch (id e) {} }
@end

static UILabel *ZLabel(id parent, NSInteger align) {
    UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(0,0,10,10)];
    [l setTextAlignment:align];
    [l setUserInteractionEnabled:NO];
    [parent addSubview:l];
    return l;
}

static void ZCreateInner(void);
static void ZCreate(void *ctx) { (void)ctx; @try { ZCreateInner(); } @catch (id e) { gWindow = nil; } }
static void ZCreateInner(void) {
    if (gWindow) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    gWindow = [[UIWindow alloc] initWithFrame:screen];
    @try { id kw = [[UIApplication sharedApplication] keyWindow]; if (kw) [gWindow setWindowScene:[kw windowScene]]; } @catch (id e) {}
    [gWindow setWindowLevel:100000.0];
    @try { [gWindow _setSecure:YES]; } @catch (id e) {}
    [gWindow setBackgroundColor:[UIColor blackColor]];
    [gWindow setUserInteractionEnabled:NO];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor blackColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [gWindow setRootViewController:vc];

    gContainer = [[UIView alloc] initWithFrame:screen];
    [gContainer setBackgroundColor:[UIColor clearColor]];
    [gContainer setUserInteractionEnabled:NO];
    [[vc view] addSubview:gContainer];
    gInner = [[UIView alloc] initWithFrame:screen];
    [gInner setBackgroundColor:[UIColor clearColor]];
    [gInner setUserInteractionEnabled:NO];
    [gContainer addSubview:gInner];

    gDate = ZLabel(gInner, 0);
    gTime = ZLabel(gInner, 0);
    gSec = ZLabel(gInner, 0);
    for (int i = 0; i < 7; i++) {
        gDots[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,36,36)];
        [gDots[i] setUserInteractionEnabled:NO];
        [[gDots[i] layer] setMasksToBounds:YES];
        [gInner addSubview:gDots[i]];
        gDotLabels[i] = ZLabel(gDots[i], 1);
        [gDotLabels[i] setFont:[UIFont systemFontOfSize:15 weight:0.55]];
    }

    gCard = [[UIView alloc] initWithFrame:CGRectMake(0,0,10,10)];
    [gCard setUserInteractionEnabled:NO];
    [[gCard layer] setMasksToBounds:YES];
    [gInner addSubview:gCard];

    gRingSecTrack = ZRing(CGPointMake(0,0), 10, 4, nil, 1);
    gRingSec = ZRing(CGPointMake(0,0), 10, 4, nil, 1);
    gRingTrack = ZRing(CGPointMake(0,0), 10, 14, nil, 1);
    gRingBatt = ZRing(CGPointMake(0,0), 10, 14, nil, 1);
    [gRingBatt setStrokeEnd:0];
    [gRingBatt setShadowRadius:12];
    [gRingBatt setShadowOffset:CGSizeMake(0, 0)];
    [[gCard layer] addSublayer:gRingSecTrack];
    [[gCard layer] addSublayer:gRingSec];
    [[gCard layer] addSublayer:gRingTrack];
    [[gCard layer] addSublayer:gRingBatt];
    gBolt = [CAShapeLayer layer];
    [[gCard layer] addSublayer:gBolt];

    gBattTitle = ZLabel(gCard, 1);
    [gBattTitle setText:[NSString stringWithUTF8String:"B A T T E R Y"]];
    [gBattTitle setFont:[UIFont systemFontOfSize:13 weight:0.55]];
    gPct = ZLabel(gCard, 1);
    gCharge = ZLabel(gCard, 1);
    [gCharge setFont:[UIFont systemFontOfSize:19 weight:0.5]];
    gFull = ZLabel(gCard, 1);
    [gFull setFont:[UIFont monospacedDigitSystemFontOfSize:16 weight:0.4]];

    ZApplyColors();
    [gWindow setHidden:YES];
    static ZStandByTicker *ticker = nil;
    ticker = [[ZStandByTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:0.1 target:ticker selector:sel_registerName("tick:") userInfo:nil repeats:YES];
}

__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zstandby/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
