void *memcpy(void *, const void *, unsigned long);
// ZStandBy Ultra 7.0 — real iOS StandBy-style clock by taym (ZTR)
// Forced-landscape full-screen StandBy when charging + locked:
// huge digital clock, date, week dots, glass widget card with an
// animated battery ring, a smooth seconds ring and a drawn bolt.
// Springy appear, minute flip, breathing glow, burn-in drift,
// red night mode. Skipable (tap/long-press/swipe), swipeable styles
// (Clock / Rings / Calendar / Photo), Live Activity card. Lockscreen only.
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
time_t mktime(struct tm *);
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
- (CGRect)frame;
- (void)setBounds:(CGRect)f;
- (void)setCenter:(CGPoint)p;
- (void)setTransform:(CGAffineTransform)t;
- (void)setBackgroundColor:(id)c;
- (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h;
- (BOOL)isHidden;
- (void)setAlpha:(CGFloat)a;
- (void)addSubview:(id)v;
- (void)addGestureRecognizer:(id)g;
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
@interface UIGestureRecognizer : NSObject
- (id)initWithTarget:(id)t action:(SEL)a;
@end
@interface UITapGestureRecognizer : UIGestureRecognizer
@end
@interface UILongPressGestureRecognizer : UIGestureRecognizer
- (void)setMinimumPressDuration:(double)d;
@end
@interface UISwipeGestureRecognizer : UIGestureRecognizer
- (void)setDirection:(NSUInteger)d;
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
static int gSkipGesture = 0; // 0 tap+long, 1 tap, 2 swipe, 3 long-press, 4 any
static BOOL gSkipAnim = YES, gSkipHint = YES, gLiveCard = YES;
static int gDefaultStyle = 0;
static int gGradientTheme = 0; static BOOL gGradientBg = YES;
static double gFontWeight = 0.62;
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
    gSkipGesture = (int)ZPrefD("skipGesture", 0, 0, 4);
    gSkipAnim = ZPrefD("skipAnimation", 1, 0, 1) > 0.5;
    gSkipHint = ZPrefD("skipHint", 1, 0, 1) > 0.5;
    gLiveCard = ZPrefD("liveCard", 1, 0, 1) > 0.5;
    gDefaultStyle = (int)ZPrefD("defaultStyle", 0, 0, 5);
    gGradientTheme = (int)ZPrefD("gradientTheme", 0, 0, 4);
    gGradientBg = ZPrefD("gradientBg", 1, 0, 1) > 0.5;
    gFontWeight = ZPrefD("fontWeight", 0.62, 0.1, 0.95);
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
static UIView *gCal = nil, *gPhoto = nil, *gLive = nil, *gLiveDot = nil;
static UIView *gBlob[3];
static UILabel *gCalTitle = nil, *gCalSub = nil, *gCalDays[42];
static UILabel *gPhotoTime = nil, *gPhotoDate = nil, *gLiveText = nil, *gHint = nil;
static UIView *gPageDots[6];
static UIView *gMusic = nil, *gWidgets = nil, *gGradBg = nil, *gGB[3];
static UILabel *gMusicTitle = nil, *gMusicArtist = nil, *gMusicState = nil;
static UIView *gEQ[5]; static UIView *gArtDisc = nil;
static UIView *gWCard[4]; static UILabel *gWTitle[4], *gWValue[4], *gWSub[4];
static int gStyle = 0, gStyleInit = 0;
static BOOL gSkipped = NO, gSkipAnimating = NO;
static double gSkipT = 0, gStyleT = 1, gHintT = 0;
static int gLastCalDay = -1;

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

    if (gStyle == 1) { // Rings style: card centered, bigger
        cardW = LH * 0.72; cardH = LH * 0.86;
        cardX = (LW - cardW) / 2; cardY = (LH - cardH) / 2;
        [gCard setFrame:CGRectMake(cardX, cardY, cardW, cardH)];
        c = CGPointMake(cardW/2, cardH * 0.45);
        rBatt = cardH * 0.26; rSec = rBatt + 16;
        for (int i = 0; i < 4; i++) {
            UIBezierPath *p2 = [UIBezierPath bezierPathWithArcCenter:c radius:(i < 2 ? rSec : rBatt)
                startAngle:-1.5707963 endAngle:4.712389 clockwise:YES];
            [rings[i] setPath:[p2 CGPath]];
            [rings[i] setFrame:CGRectMake(0, 0, cardW, cardH)];
        }
        UIBezierPath *bolt2 = [UIBezierPath bezierPath];
        [bolt2 moveToPoint:CGPointMake(c.x + 7, c.y - 52)];
        [bolt2 addLineToPoint:CGPointMake(c.x - 13, c.y - 14)];
        [bolt2 addLineToPoint:CGPointMake(c.x - 2, c.y - 14)];
        [bolt2 addLineToPoint:CGPointMake(c.x - 7, c.y + 8)];
        [bolt2 addLineToPoint:CGPointMake(c.x + 15, c.y - 28)];
        [bolt2 addLineToPoint:CGPointMake(c.x + 3, c.y - 28)];
        [bolt2 closePath];
        [gBolt setPath:[bolt2 CGPath]];
        [gBolt setFrame:CGRectMake(0, 0, cardW, cardH)];
    }
    [gBattTitle setFrame:CGRectMake(0, 16, cardW, 22)];
    [gPct setFrame:CGRectMake(0, c.y + 12, cardW, 52)];
    [gPct setFont:[UIFont monospacedDigitSystemFontOfSize:40 weight:0.6]];
    [gCharge setFrame:CGRectMake(0, cardH - 74, cardW, 28)];
    [gFull setFrame:CGRectMake(0, cardH - 44, cardW, 24)];

    // Calendar + widgets style
    [gCal setFrame:CGRectMake(0, 0, LW, LH)];
    [gCalTitle setFrame:CGRectMake(48, 36, LW * 0.55, 64)];
    [gCalTitle setFont:[UIFont systemFontOfSize:52 weight:0.62]];
    [gCalSub setFrame:CGRectMake(50, 104, LW * 0.55, 30)];
    [gCalSub setFont:[UIFont systemFontOfSize:20 weight:0.4]];
    CGFloat cell = 44, gx = 48, gy = 150;
    for (int i = 0; i < 42; i++) {
        [gCalDays[i] setFrame:CGRectMake(gx + (i % 7) * cell, gy + (i / 7) * 40, cell, 36)];
        [gCalDays[i] setFont:[UIFont monospacedDigitSystemFontOfSize:19 weight:0.45]];
        [[gCalDays[i] layer] setCornerRadius:18];
        [[gCalDays[i] layer] setMasksToBounds:YES];
    }
    // Photo-gradient style
    [gPhoto setFrame:CGRectMake(0, 0, LW, LH)];
    [gBlob[0] setFrame:CGRectMake(-LW*0.15, -LH*0.55, LW*0.75, LH*1.1)];
    [gBlob[1] setFrame:CGRectMake(LW*0.45, -LH*0.35, LW*0.7, LH*1.05)];
    [gBlob[2] setFrame:CGRectMake(LW*0.2, LH*0.45, LW*0.65, LH*0.9)];
    for (int i = 0; i < 3; i++) [[gBlob[i] layer] setCornerRadius:LH * 0.5];
    [gPhotoTime setFrame:CGRectMake(0, LH/2 - 105, LW, 170)];
    [gPhotoTime setFont:[UIFont monospacedDigitSystemFontOfSize:150 * gClockScale weight:gFontWeight]];
    [gPhotoDate setFrame:CGRectMake(0, LH/2 + 72, LW, 36)];
    [gPhotoDate setFont:[UIFont systemFontOfSize:26 weight:0.45]];
    // Live Activity card + hint + page dots
    CGFloat liveW = 360;
    [gLive setFrame:CGRectMake((LW - liveW)/2, LH - 92, liveW, 54)];
    [[gLive layer] setCornerRadius:27];
    [gLiveDot setFrame:CGRectMake(18, 19, 16, 16)];
    [[gLiveDot layer] setCornerRadius:8];
    [gLiveText setFrame:CGRectMake(46, 12, liveW - 60, 30)];
    [gLiveText setFont:[UIFont systemFontOfSize:18 weight:0.5]];
    [gHint setFrame:CGRectMake(0, LH - 34, LW, 24)];
    [gHint setFont:[UIFont systemFontOfSize:15 weight:0.4]];
    for (int i = 0; i < 6; i++) {
        CGFloat d = (i == gStyle) ? 9 : 7;
        [gPageDots[i] setFrame:CGRectMake(LW/2 - 51 + i * 18, 22, d, d)];
        [[gPageDots[i] layer] setCornerRadius:d/2];
    }
    // Ultra 7.0: gradient background, Music style, Widgets style
    [gGradBg setFrame:CGRectMake(0, 0, LW, LH)];
    [gGB[0] setFrame:CGRectMake(-LW*0.2, -LH*0.6, LW*0.8, LH*1.15)];
    [gGB[1] setFrame:CGRectMake(LW*0.5, -LH*0.4, LW*0.75, LH*1.1)];
    [gGB[2] setFrame:CGRectMake(LW*0.15, LH*0.5, LW*0.7, LH*0.95)];
    for (int i = 0; i < 3; i++) [[gGB[i] layer] setCornerRadius:LH * 0.5];
    [gMusic setFrame:CGRectMake(0, 0, LW, LH)];
    CGFloat disc = LH * 0.52;
    [gArtDisc setFrame:CGRectMake(70, (LH - disc)/2, disc, disc)];
    [[gArtDisc layer] setCornerRadius:disc/2];
    CGFloat mx = 70 + disc + 44, mw = LW - mx - 50;
    [gMusicTitle setFrame:CGRectMake(mx, LH/2 - 108, mw, 52)];
    [gMusicTitle setFont:[UIFont systemFontOfSize:40 weight:gFontWeight]];
    [gMusicArtist setFrame:CGRectMake(mx, LH/2 - 52, mw, 34)];
    [gMusicArtist setFont:[UIFont systemFontOfSize:24 weight:0.4]];
    [gMusicState setFrame:CGRectMake(mx, LH/2 + 52, mw, 30)];
    [gMusicState setFont:[UIFont systemFontOfSize:19 weight:0.5]];
    for (int i = 0; i < 5; i++)
        [gEQ[i] setFrame:CGRectMake(mx + i * 26, LH/2 + 6, 14, 34)];
    [gWidgets setFrame:CGRectMake(0, 0, LW, LH)];
    CGFloat ww = (LW - 120) / 2, wh = (LH - 150) / 2;
    for (int i = 0; i < 4; i++) {
        CGFloat wx = 48 + (i % 2) * (ww + 24), wy = 56 + (i / 2) * (wh + 20);
        [gWCard[i] setFrame:CGRectMake(wx, wy, ww, wh)];
        [[gWCard[i] layer] setCornerRadius:28];
        [gWTitle[i] setFrame:CGRectMake(24, 16, ww - 48, 24)];
        [gWTitle[i] setFont:[UIFont systemFontOfSize:15 weight:0.6]];
        [gWValue[i] setFrame:CGRectMake(24, wh/2 - 34, ww - 48, 62)];
        [gWValue[i] setFont:[UIFont monospacedDigitSystemFontOfSize:44 weight:gFontWeight]];
        [gWSub[i] setFrame:CGRectMake(24, wh - 44, ww - 48, 26)];
        [gWSub[i] setFont:[UIFont systemFontOfSize:17 weight:0.4]];
    }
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
    [gCalTitle setTextColor:ZPrimary()];
    [gCalSub setTextColor:gNight ? ZColor(1,0.45,0.4,0.9) : ZColor(1,1,1,0.6)];
    [gPhotoTime setTextColor:[UIColor whiteColor]];
    [gPhotoDate setTextColor:ZColor(1,1,1,0.85)];
    // custom gradient themes: 0 ZTR 1 Sunset 2 Ocean 3 Candy 4 Mono
    CGFloat gr[5][3][3] = {
        {{0.05,0.45,0.35},{0.1,0.25,0.75},{0.55,0.2,0.75}},
        {{0.95,0.45,0.15},{0.85,0.2,0.45},{0.45,0.15,0.65}},
        {{0.05,0.6,0.75},{0.05,0.3,0.85},{0.1,0.75,0.6}},
        {{0.95,0.45,0.75},{0.55,0.4,0.95},{0.35,0.8,0.95}},
        {{0.35,0.35,0.38},{0.2,0.2,0.24},{0.5,0.5,0.55}}};
    for (int i = 0; i < 3; i++) {
        id gc = gNight ? ZColor(0.55 - i*0.08, 0.08, 0.05 + i*0.04, 0.85)
                       : ZColor(gr[gGradientTheme][i][0], gr[gGradientTheme][i][1], gr[gGradientTheme][i][2], 0.8);
        [gBlob[i] setBackgroundColor:gc];
        [gGB[i] setBackgroundColor:gc];
    }
    [gGradBg setAlpha:gGradientBg ? 0.55 : 0];
    [gMusicTitle setTextColor:ZPrimary()];
    [gMusicArtist setTextColor:gNight ? ZColor(1,0.45,0.4,0.9) : ZColor(1,1,1,0.65)];
    [gMusicState setTextColor:ZAccent()];
    [gArtDisc setBackgroundColor:gNight ? ZColor(1,0.15,0.1,0.16) : ZColor(1,1,1,0.12)];
    [[gArtDisc layer] setBorderColor:[ZAccent() CGColor]];
    for (int i = 0; i < 5; i++) { [gEQ[i] setBackgroundColor:ZAccent()]; [[gEQ[i] layer] setCornerRadius:7]; }
    for (int i = 0; i < 4; i++) {
        [gWCard[i] setBackgroundColor:gNight ? ZColor(1,0.15,0.1,0.08) : ZColor(1,1,1,0.09)];
        [[gWCard[i] layer] setBorderColor:[(gNight ? ZColor(1,0.3,0.25,0.25) : ZColor(1,1,1,0.15)) CGColor]];
        [gWTitle[i] setTextColor:gNight ? ZColor(1,0.45,0.4,0.85) : ZColor(1,1,1,0.5)];
        [gWValue[i] setTextColor:ZPrimary()];
        [gWSub[i] setTextColor:gNight ? ZColor(1,0.5,0.45,0.9) : ZColor(1,1,1,0.65)];
    }
    [gLive setBackgroundColor:gNight ? ZColor(1,0.15,0.1,0.14) : ZColor(1,1,1,0.13)];
    [[gLive layer] setBorderColor:[(gNight ? ZColor(1,0.3,0.25,0.3) : ZColor(1,1,1,0.18)) CGColor]];
    [gLiveDot setBackgroundColor:ZAccent()];
    [gLiveText setTextColor:ZPrimary()];
    [gHint setTextColor:gNight ? ZColor(1,0.5,0.45,0.9) : ZColor(1,1,1,0.55)];
    for (int i = 0; i < 6; i++)
        [gPageDots[i] setBackgroundColor:(i == gStyle) ? ZPrimary()
            : (gNight ? ZColor(1,0.3,0.25,0.35) : ZColor(1,1,1,0.3))];
}

static void ZSkip(void) {
    if (gSkipped) return;
    gSkipped = YES; gSkipT = 0;
    gSkipAnimating = gSkipAnim;
    if (!gSkipAnim && gWindow) { [gWindow setHidden:YES]; [gWindow setUserInteractionEnabled:NO]; }
}
static BOOL ZSkipAllowed(int kind) { // 0 tap, 1 swipe, 2 long-press
    switch (gSkipGesture) {
        case 1: return kind == 0;
        case 2: return kind == 1;
        case 3: return kind == 2;
        case 4: return YES;
        default: return kind == 0 || kind == 2; // tap + long-press, never fights unlock swipe
    }
}
static void ZSetStyle(int st) {
    if (st < 0) st = 5; if (st > 5) st = 0;
    if (st == gStyle) return;
    gStyle = st; gStyleT = 0;
    if (gLW > 0) ZLayout(gLW, gLH);
    ZApplyColors();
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
    if (!gLocked || !charging) { gSkipped = NO; gSkipAnimating = NO; } // skip resets next lock / replug
    BOOL visible = gEnabled && (charging || !gChargingOnly) && gLocked && (!gSkipped || gSkipAnimating);
    [gWindow setHidden:!visible];
    [gWindow setUserInteractionEnabled:visible && !gSkipped];
    if (!visible) { gWasVisible = NO; return; }
    if (!gStyleInit) { gStyleInit = 1; gStyle = gDefaultStyle; }
    if (!gWasVisible) { gWasVisible = YES; gAppear = 0; gRingShown = 0; gHintT = 0; }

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
        [gTime setFont:[UIFont monospacedDigitSystemFontOfSize:138 * gClockScale weight:gFontWeight]];
        const char *days[7] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
        const char *mons[12] = {"January","February","March","April","May","June","July","August","September","October","November","December"};
        snprintf(buf, sizeof(buf), "%s, %s %d", days[lt->tm_wday], mons[lt->tm_mon], lt->tm_mday);
        [gDate setText:[NSString stringWithUTF8String:buf]];
        snprintf(buf, sizeof(buf), "%02d sec   %s", lt->tm_sec, lt->tm_hour < 12 ? "AM" : "PM");
        [gSec setText:[NSString stringWithUTF8String:buf]];
        snprintf(buf, sizeof(buf), "%d:%02d", lt->tm_hour % 12 ? lt->tm_hour % 12 : 12, lt->tm_min);
        [gPhotoTime setText:[NSString stringWithUTF8String:buf]];
        snprintf(buf, sizeof(buf), "%s, %s %d", days[lt->tm_wday], mons[lt->tm_mon], lt->tm_mday);
        [gPhotoDate setText:[NSString stringWithUTF8String:buf]];
        snprintf(buf, sizeof(buf), "%s %d", mons[lt->tm_mon], lt->tm_year + 1900);
        [gCalTitle setText:[NSString stringWithUTF8String:buf]];
        snprintf(buf, sizeof(buf), "%s, %s %d  -  swipe for styles", days[lt->tm_wday], mons[lt->tm_mon], lt->tm_mday);
        [gCalSub setText:[NSString stringWithUTF8String:buf]];
        if (lt->tm_mday != gLastCalDay) {
            gLastCalDay = lt->tm_mday;
            struct tm first = *lt; first.tm_mday = 1;
            time_t ft = mktime(&first); struct tm *fl = localtime(&ft);
            int lead = (fl->tm_wday + 6) % 7; // Monday-first
            static const int mdays[12] = {31,28,31,30,31,30,31,31,30,31,30,31};
            int dim = mdays[lt->tm_mon];
            if (lt->tm_mon == 1 && ((lt->tm_year+1900)%4==0)) dim = 29;
            for (int i = 0; i < 42; i++) {
                int dnum = i - lead + 1;
                if (dnum < 1 || dnum > dim) { [gCalDays[i] setText:[NSString stringWithUTF8String:""]]; [gCalDays[i] setBackgroundColor:[UIColor clearColor]]; }
                else {
                    snprintf(buf, sizeof(buf), "%d", dnum);
                    [gCalDays[i] setText:[NSString stringWithUTF8String:buf]];
                    BOOL today2 = (dnum == lt->tm_mday);
                    [gCalDays[i] setBackgroundColor:today2 ? ZAccent() : [UIColor clearColor]];
                    [gCalDays[i] setTextColor:today2 ? [UIColor blackColor] : ZPrimary()];
                }
            }
        }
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
            BOOL music = NO;
            @try {
                Class mc = objc_getClass("SBMediaController");
                id mcc = mc ? objc_msgSend((id)mc, sel_registerName("sharedInstance")) : nil;
                if (mcc && [mcc respondsToSelector:sel_registerName("isPlaying")]) {
                    BOOL (*bfn2)(id, SEL) = (BOOL (*)(id, SEL))objc_msgSend;
                    music = bfn2(mcc, sel_registerName("isPlaying"));
                }
            } @catch (id e) {}
            if (music) snprintf(buf, sizeof(buf), "Now Playing  -  %d%%", pct);
            else snprintf(buf, sizeof(buf), "%s  -  %d%%", bst == 3 ? "Fully Charged" : "Charging", pct);
            [gLiveText setText:[NSString stringWithUTF8String:buf]];
            // Ultra Music + Widgets data (honest: title best-effort, no weather source)
            const char *mtitle = music ? "Now Playing" : "Not Playing";
            const char *martist = music ? "Music" : "Play music to see it here";
            static char titleBuf[128], artistBuf[128];
            @try {
                Class mc2 = objc_getClass("SBMediaController");
                id mcc2 = mc2 ? objc_msgSend((id)mc2, sel_registerName("sharedInstance")) : nil;
                id info = nil;
                if (mcc2 && [mcc2 respondsToSelector:sel_registerName("nowPlayingInfo")])
                    info = objc_msgSend(mcc2, sel_registerName("nowPlayingInfo"));
                if (info) {
                    id t = objc_msgSend(info, sel_registerName("objectForKey:"), [NSString stringWithUTF8String:"title"]);
                    id a = objc_msgSend(info, sel_registerName("objectForKey:"), [NSString stringWithUTF8String:"artist"]);
                    if (t) { snprintf(titleBuf, sizeof(titleBuf), "%s", ((const char *(*)(id, SEL))objc_msgSend)(t, sel_registerName("UTF8String"))); mtitle = titleBuf; }
                    if (a) { snprintf(artistBuf, sizeof(artistBuf), "%s", ((const char *(*)(id, SEL))objc_msgSend)(a, sel_registerName("UTF8String"))); martist = artistBuf; }
                }
            } @catch (id e) {}
            [gMusicTitle setText:[NSString stringWithUTF8String:mtitle]];
            [gMusicArtist setText:[NSString stringWithUTF8String:martist]];
            snprintf(buf, sizeof(buf), "%s  -  %d%%", music ? "Playing" : "Paused", pct);
            [gMusicState setText:[NSString stringWithUTF8String:buf]];
            snprintf(buf, sizeof(buf), "%d%%", pct);
            [gWValue[0] setText:[NSString stringWithUTF8String:buf]];
            [gWSub[0] setText:[NSString stringWithUTF8String:(bst == 3 ? "Fully Charged" : "Charging")]];
            snprintf(buf, sizeof(buf), "%d:%02d", lt->tm_hour % 12 ? lt->tm_hour % 12 : 12, lt->tm_min);
            [gWValue[1] setText:[NSString stringWithUTF8String:buf]];
            snprintf(buf, sizeof(buf), "%s %d", mons[lt->tm_mon], lt->tm_mday);
            [gWSub[1] setText:[NSString stringWithUTF8String:buf]];
            [gWValue[2] setText:[NSString stringWithUTF8String:days[lt->tm_wday]]];
            snprintf(buf, sizeof(buf), "%s %d, %d", mons[lt->tm_mon], lt->tm_mday, lt->tm_year + 1900);
            [gWSub[2] setText:[NSString stringWithUTF8String:buf]];
            [gWValue[3] setText:[NSString stringWithUTF8String:"--"]];
            [gWSub[3] setText:[NSString stringWithUTF8String:"No weather source yet"]];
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

    // ---- styles / skip / hint (6.0) ----
    BOOL clockEls = (gStyle == 0);
    [gTime setHidden:!clockEls]; [gDate setHidden:!clockEls]; [gSec setHidden:!clockEls];
    for (int i = 0; i < 7; i++) { if (!clockEls) { [gDots[i] setHidden:YES]; [gDotLabels[i] setHidden:YES]; } }
    [gCard setHidden:!(gStyle == 0 || gStyle == 1)];
    [gCal setHidden:gStyle != 2];
    [gPhoto setHidden:gStyle != 3];
    [gMusic setHidden:gStyle != 4];
    [gWidgets setHidden:gStyle != 5];
    [gGradBg setHidden:gStyle == 3];
    [gLive setHidden:!gLiveCard || gStyle == 1 || gStyle == 4 || gStyle == 5];
    for (int i = 0; i < 5; i++) { // EQ bars dance only while music style visible
        double h = 10 + 22 * (0.5 + 0.5 * sin(frac * 6.28 + i * 1.3));
        CGRect ef = CGRectMake(0, 0, 14, h);
        // keep x from layout: recompute from music title frame origin
        ef.origin.x = [gMusicTitle frame].origin.x + i * 26;
        ef.origin.y = LH/2 + 40 - h;
        [gEQ[i] setFrame:ef];
    }
    if (gStyleT < 1) gStyleT += 0.09; // springy style crossfade/slide
    double se = 1 - (1 - gStyleT) * (1 - gStyleT);
    [gCal setAlpha:se]; [gPhoto setAlpha:se]; [gMusic setAlpha:se]; [gWidgets setAlpha:se];
    if (gStyle == 1 || gStyle == 0) [gCard setAlpha:0.35 + 0.65 * se];
    gHintT += 0.1;
    [gHint setHidden:!gSkipHint || gHintT > 6];
    [gHint setAlpha:gHintT < 4.5 ? 0.9 : (6 - gHintT) / 1.5 * 0.9];
    [gHint setText:[NSString stringWithUTF8String:
        gSkipGesture == 2 ? "Swipe up or down to skip  -  swipe sideways for styles" :
        gSkipGesture == 3 ? "Long-press to skip  -  swipe sideways for styles" :
                            "Tap to skip  -  swipe sideways for styles"]];
    for (int i = 0; i < 6; i++) [gPageDots[i] setHidden:NO];
    if (gSkipAnimating) { // Apple spring shrink/fade out
        gSkipT += 0.11;
        double k = gSkipT > 1 ? 1 : gSkipT;
        double out = 1 - (1 - k) * (1 - k);
        CGFloat sc = (0.94 + 0.06 * ease) * (1 - 0.10 * out);
        CGAffineTransform st2; st2.a = sc; st2.b = 0; st2.c = 0; st2.d = sc; st2.tx = 0; st2.ty = 0;
        [gInner setTransform:st2];
        [gInner setAlpha:ease * (1 - out)];
        [gInner setCenter:CGPointMake(LW/2 + driftX, LH/2 + driftY + 26 * out)];
        if (gSkipT >= 1) {
            gSkipAnimating = NO;
            [gWindow setHidden:YES];
            [gWindow setUserInteractionEnabled:NO];
            gWasVisible = NO;
        }
    }
}

@interface ZStandByTicker : NSObject
- (void)tick:(id)t;
- (void)onTap:(id)g;
- (void)onLong:(id)g;
- (void)onSwipeL:(id)g;
- (void)onSwipeR:(id)g;
- (void)onSwipeUp:(id)g;
- (void)onSwipeDown:(id)g;
@end
@implementation ZStandByTicker
- (void)tick:(id)t { @try { ZUpdate(); } @catch (id e) {} }
- (void)onTap:(id)g { (void)g; @try { if (ZSkipAllowed(0)) ZSkip(); } @catch (id e) {} }
- (void)onLong:(id)g { (void)g; @try { if (ZSkipAllowed(2)) ZSkip(); } @catch (id e) {} }
- (void)onSwipeL:(id)g { (void)g; @try { ZSetStyle(gStyle + 1); } @catch (id e) {} }
- (void)onSwipeR:(id)g { (void)g; @try { ZSetStyle(gStyle - 1); } @catch (id e) {} }
- (void)onSwipeUp:(id)g { (void)g; @try { if (ZSkipAllowed(1)) ZSkip(); } @catch (id e) {} }
- (void)onSwipeDown:(id)g { (void)g; @try { if (ZSkipAllowed(1)) ZSkip(); } @catch (id e) {} }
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
    [gWindow setUserInteractionEnabled:NO]; // enabled only while shown (skip)
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor blackColor]];
    [[vc view] setUserInteractionEnabled:YES];
    [gWindow setRootViewController:vc];

    gContainer = [[UIView alloc] initWithFrame:screen];
    [gContainer setBackgroundColor:[UIColor clearColor]];
    [gContainer setUserInteractionEnabled:YES];
    [[vc view] addSubview:gContainer];
    gInner = [[UIView alloc] initWithFrame:screen];
    [gInner setBackgroundColor:[UIColor clearColor]];
    [gInner setUserInteractionEnabled:NO];
    [gContainer addSubview:gInner];

    gGradBg = [[UIView alloc] initWithFrame:screen];
    [gGradBg setUserInteractionEnabled:NO];
    [gInner addSubview:gGradBg];
    for (int i = 0; i < 3; i++) {
        gGB[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,10,10)];
        [gGB[i] setUserInteractionEnabled:NO];
        [[gGB[i] layer] setMasksToBounds:YES];
        [gGradBg addSubview:gGB[i]];
    }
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

    // Calendar / Photo / Live / hint / page dots (6.0), behind card order kept simple
    gPhoto = [[UIView alloc] initWithFrame:screen];
    [gPhoto setUserInteractionEnabled:NO]; [gPhoto setHidden:YES];
    [gInner addSubview:gPhoto];
    for (int i = 0; i < 3; i++) {
        gBlob[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,10,10)];
        [gBlob[i] setUserInteractionEnabled:NO];
        [[gBlob[i] layer] setMasksToBounds:YES];
        [gPhoto addSubview:gBlob[i]];
    }
    gPhotoTime = ZLabel(gPhoto, 1);
    gPhotoDate = ZLabel(gPhoto, 1);
    gCal = [[UIView alloc] initWithFrame:screen];
    [gCal setUserInteractionEnabled:NO]; [gCal setHidden:YES];
    [gInner addSubview:gCal];
    gCalTitle = ZLabel(gCal, 0);
    gCalSub = ZLabel(gCal, 0);
    for (int i = 0; i < 42; i++) gCalDays[i] = ZLabel(gCal, 1);
    gLive = [[UIView alloc] initWithFrame:CGRectMake(0,0,10,10)];
    [gLive setUserInteractionEnabled:NO];
    [[gLive layer] setMasksToBounds:YES];
    [[gLive layer] setBorderWidth:1];
    @try { if ([[gLive layer] respondsToSelector:sel_registerName("setCornerCurve:")])
        objc_msgSend([gLive layer], sel_registerName("setCornerCurve:"), [NSString stringWithUTF8String:"continuous"]); } @catch (id e) {}
    [gInner addSubview:gLive];
    gLiveDot = [[UIView alloc] initWithFrame:CGRectMake(0,0,16,16)];
    [gLiveDot setUserInteractionEnabled:NO];
    [[gLiveDot layer] setMasksToBounds:YES];
    [gLive addSubview:gLiveDot];
    gLiveText = ZLabel(gLive, 0);
    gHint = ZLabel(gInner, 1);
    for (int i = 0; i < 6; i++) {
        gPageDots[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,7,7)];
        [gPageDots[i] setUserInteractionEnabled:NO];
        [[gPageDots[i] layer] setMasksToBounds:YES];
        [gInner addSubview:gPageDots[i]];
    }
    @try { if ([[gCard layer] respondsToSelector:sel_registerName("setCornerCurve:")])
        objc_msgSend([gCard layer], sel_registerName("setCornerCurve:"), [NSString stringWithUTF8String:"continuous"]); } @catch (id e) {}

    gMusic = [[UIView alloc] initWithFrame:screen];
    [gMusic setUserInteractionEnabled:NO]; [gMusic setHidden:YES];
    [gInner addSubview:gMusic];
    gArtDisc = [[UIView alloc] initWithFrame:CGRectMake(0,0,10,10)];
    [gArtDisc setUserInteractionEnabled:NO];
    [[gArtDisc layer] setMasksToBounds:YES];
    [[gArtDisc layer] setBorderWidth:3];
    [gMusic addSubview:gArtDisc];
    UILabel *note = ZLabel(gArtDisc, 1);
    [note setText:[NSString stringWithUTF8String:"\u266A"]];
    [note setFont:[UIFont systemFontOfSize:90 weight:0.6]];
    [note setFrame:CGRectMake(0, 60, 220, 120)];
    gMusicTitle = ZLabel(gMusic, 0);
    gMusicArtist = ZLabel(gMusic, 0);
    gMusicState = ZLabel(gMusic, 0);
    for (int i = 0; i < 5; i++) {
        gEQ[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,14,20)];
        [gEQ[i] setUserInteractionEnabled:NO];
        [[gEQ[i] layer] setMasksToBounds:YES];
        [gMusic addSubview:gEQ[i]];
    }
    gWidgets = [[UIView alloc] initWithFrame:screen];
    [gWidgets setUserInteractionEnabled:NO]; [gWidgets setHidden:YES];
    [gInner addSubview:gWidgets];
    const char *wt[4] = {"B A T T E R Y", "C L O C K", "C A L E N D A R", "W E A T H E R"};
    for (int i = 0; i < 4; i++) {
        gWCard[i] = [[UIView alloc] initWithFrame:CGRectMake(0,0,10,10)];
        [gWCard[i] setUserInteractionEnabled:NO];
        [[gWCard[i] layer] setMasksToBounds:YES];
        [[gWCard[i] layer] setBorderWidth:1];
        [gWidgets addSubview:gWCard[i]];
        gWTitle[i] = ZLabel(gWCard[i], 0);
        [gWTitle[i] setText:[NSString stringWithUTF8String:wt[i]]];
        gWValue[i] = ZLabel(gWCard[i], 0);
        gWSub[i] = ZLabel(gWCard[i], 0);
    }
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
    @try {
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:ticker action:sel_registerName("onTap:")];
        [gContainer addGestureRecognizer:tap];
        UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:ticker action:sel_registerName("onLong:")];
        [lp setMinimumPressDuration:0.55];
        [gContainer addGestureRecognizer:lp];
        struct { NSUInteger dir; const char *act; } sw[4] = {
            {2, "onSwipeL:"}, {1, "onSwipeR:"}, {4, "onSwipeUp:"}, {8, "onSwipeDown:"}};
        for (int i = 0; i < 4; i++) {
            UISwipeGestureRecognizer *g = [[UISwipeGestureRecognizer alloc] initWithTarget:ticker action:sel_registerName(sw[i].act)];
            [g setDirection:sw[i].dir];
            [gContainer addGestureRecognizer:g];
        }
    } @catch (id e) {}
    [NSTimer scheduledTimerWithTimeInterval:0.1 target:ticker selector:sel_registerName("tick:") userInfo:nil repeats:YES];
}

__attribute__((constructor)) static void ZInit(void) {
    ZLoadPrefs();
    CFStringRef n = ZIStr("com.ztr.zstandby/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZPrefsChanged, n, 0, 4);
    CFRelease(n);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCreate);
}
