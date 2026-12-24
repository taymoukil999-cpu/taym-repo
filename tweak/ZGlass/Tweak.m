void *memcpy(void *, const void *, unsigned long);
// ZGlass 3.0.0 — Liquid Glass dock + top bar by taym (ZTR)
// SpringBoard only. Floating glass dock (Phone / Safari / Messages /
// Music vector icons, drawn with CAShapeLayer — no emoji) and a glass
// top bar (clock, date, battery %) with real UIVisualEffectView blur,
// specular top highlight, hairline border and soft shadow. Visual
// overlay only: the icons are decorative, not tappable, and both
// windows are sized to their panel (never full-screen) with
// userInteractionEnabled = NO, so every touch passes through to the
// Home Screen underneath. Deep live Settings, no respring, no
// SpringBoard launch hook, 6s delayed creation, crash-guarded.
// Plain Objective-C, no Logos, no blocks: builds with Theos, GitHub
// Actions, or plain clang + ld64.lld against the repo .tbd stubs.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <time.h>
#include <stdio.h>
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
struct tm { int tm_sec, tm_min, tm_hour, tm_mday, tm_mon, tm_year, tm_wday, tm_yday, tm_isdst; long tm_gmtoff; const char *tm_zone; };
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
- (void)setShadowPath:(void *)p;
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
- (id)layer;
- (void)setTransform:(CGAffineTransform)t;
@end
@interface UILabel : UIView
- (void)setText:(id)t;
- (void)setTextColor:(id)c;
- (void)setFont:(id)f;
- (void)setTextAlignment:(NSInteger)a;
@end
@interface UIFont : NSObject
+ (id)systemFontOfSize:(CGFloat)s weight:(CGFloat)w;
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
@interface UIDevice : NSObject
+ (id)currentDevice;
- (void)setBatteryMonitoringEnabled:(BOOL)e;
- (float)batteryLevel;
- (NSInteger)batteryState; // 0 unknown, 1 unplugged, 2 charging, 3 full
@end
@interface UIBlurEffect : NSObject
+ (id)effectWithStyle:(NSInteger)s;
@end
@interface UIVisualEffectView : UIView
- (id)initWithEffect:(id)e;
- (void)setEffect:(id)e;
- (id)contentView;
@end
@interface NSTimer : NSObject
+ (id)scheduledTimerWithTimeInterval:(double)ti target:(id)t selector:(SEL)s userInfo:(id)u repeats:(BOOL)r;
- (void)invalidate;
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
static CFStringRef ZGStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences (all live-applied, all clamped) ----
static BOOL pEnabled = YES, pShowDock = YES, pShowTop = YES;
static BOOL pShowLabels = YES, pShowDate = YES, pShowBattery = YES, pClock24h = YES;
static double pOpacity = 0.8;        // glass background alpha (icons stay solid)
static long pBlurStyle = 0;          // 0 Dark, 1 Light, 2 Extra Dark, 3 Ultra Thin
static double pDockCorner = 28;      // 0..42
static double pDockBottom = 18;      // pts above the bottom edge, 0..60
static double pDockWidth = 1.0;      // 0.7..1.0 of the inset width
static long pIconColor = 0;          // 0 White, 1 Green, 2 Blue, 3 Red, 4 Gold
static double pTopHeight = 46;       // 34..72
static double pTopY = 34;            // pts from the top edge, 0..90

static double ZGClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZGPref(const char *key) {
    CFStringRef d = ZGStr("com.ztr.zglass");
    CFStringRef k = ZGStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d);
    return v;
}
static BOOL ZGPrefBool(const char *key, BOOL def) {
    CFTypeRef v = ZGPref(key);
    if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZGPrefNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZGPref(key);
    if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZGClamp(r, lo, hi);
}
static void ZGLoadPrefs(void) {
    pEnabled     = ZGPrefBool("enabled", YES);
    pShowDock    = ZGPrefBool("showDock", YES);
    pShowTop     = ZGPrefBool("showTop", YES);
    pShowLabels  = ZGPrefBool("showLabels", YES);
    pShowDate    = ZGPrefBool("showDate", YES);
    pShowBattery = ZGPrefBool("showBattery", YES);
    pClock24h    = ZGPrefBool("clock24h", YES);
    pOpacity     = ZGPrefNum("opacity", 0.8, 0.1, 1.0);
    pBlurStyle   = (long)ZGPrefNum("blurStyle", 0, 0, 3);
    pDockCorner  = ZGPrefNum("dockCorner", 28, 0, 42);
    pDockBottom  = ZGPrefNum("dockBottom", 18, 0, 60);
    pDockWidth   = ZGPrefNum("dockWidth", 1.0, 0.7, 1.0);
    pIconColor   = (long)ZGPrefNum("iconColor", 0, 0, 4);
    pTopHeight   = ZGPrefNum("topHeight", 46, 34, 72);
    pTopY        = ZGPrefNum("topY", 34, 0, 90);
}

// ---- state ----
#define ZG_MARGIN 20.0   // shadow room around each panel inside its window
static UIWindow *gDockWin = nil, *gTopWin = nil;
static UIView *gDockBox = nil, *gDockClip = nil, *gDockSheen = nil, *gDockHi = nil, *gDockContent = nil;
static UIView *gTopBox = nil, *gTopClip = nil, *gTopSheen = nil, *gTopHi = nil, *gTopContent = nil;
static UIVisualEffectView *gDockBlur = nil, *gTopBlur = nil;
static UIView *gBubbles[4] = {nil, nil, nil, nil};
static UILabel *gLabels[4] = {nil, nil, nil, nil};
static CAShapeLayer *gIconStroke[4] = {nil, nil, nil, nil};
static CAShapeLayer *gIconFill[4] = {nil, nil, nil, nil};
static UILabel *gClock = nil, *gDate = nil, *gBattPct = nil;
static UIView *gBattView = nil;
static CAShapeLayer *gBattOutline = nil, *gBattFill = nil, *gBattBolt = nil;
static long gLastBlurStyle = -1;
static double gLastIconSize = -1;
static int gLastBattPct = -2, gLastBattState = -2;
static BOOL gDockWasVisible = NO, gTopWasVisible = NO;
static CGRect gDockWinFrame = {{0, 0}, {0, 0}}, gTopWinFrame = {{0, 0}, {0, 0}};
static CGRect gDockBoxFrame = {{0, 0}, {0, 0}}, gTopBoxFrame = {{0, 0}, {0, 0}};
// springy appear: progress p springs 0 -> 1 (overshoots), per panel
static double gDockP = 1, gDockV = 0, gTopP = 1, gTopV = 0;
static BOOL gDockAnim = NO, gTopAnim = NO;
static NSTimer *gAnimTimer = nil;

static id ZGC(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static BOOL ZGIsLight(void) { return pBlurStyle == 1; }
static id ZGTextColor(void) {
    return ZGIsLight() ? ZGC(0.08, 0.08, 0.1, 1) : [UIColor whiteColor];
}
static id ZGIconColor(void) {
    switch (pIconColor) {
        case 1: return ZGC(0.2, 0.82, 0.4, 1);    // green
        case 2: return ZGC(0.25, 0.55, 1, 1);     // blue
        case 3: return ZGC(1, 0.3, 0.28, 1);      // red
        case 4: return ZGC(1, 0.8, 0.3, 1);       // gold
        // white would vanish on light glass: go dark there instead
        default: return ZGIsLight() ? ZGC(0.08, 0.08, 0.1, 1) : [UIColor whiteColor];
    }
}
static NSInteger ZGBlurEffectStyle(void) {
    // UIBlurEffectStyle raw values (iOS 15): system materials
    switch (pBlurStyle) {
        case 1: return 11;  // systemUltraThinMaterialLight
        case 2: return 3;   // extraDark
        case 3: return 6;   // systemUltraThinMaterial (adaptive, clearest)
        default: return 16; // systemUltraThinMaterialDark
    }
}

static BOOL ZGRectEq(CGRect a, CGRect b) {
    return a.origin.x == b.origin.x && a.origin.y == b.origin.y &&
           a.size.width == b.size.width && a.size.height == b.size.height;
}
// Only touch frames that actually changed, so the 1s tick never fights
// the appear-spring transform on the panel box.
static void ZGSetFrame(UIView *v, CGRect f, CGRect *cache) {
    if (cache && ZGRectEq(*cache, f)) return;
    if (cache) *cache = f;
    [v setFrame:f];
}

// ---- vector dock icons (48-unit design space, scaled to the bubble) ----
static void ZGDrawIcons(double bubble) {
    if (bubble == gLastIconSize) return;
    gLastIconSize = bubble;
    double k = bubble / 48.0;
    for (int i = 0; i < 4; i++) {
        [gIconStroke[i] setFrame:CGRectMake(0, 0, bubble, bubble)];
        [gIconFill[i] setFrame:CGRectMake(0, 0, bubble, bubble)];
        UIBezierPath *s = [UIBezierPath bezierPath];
        UIBezierPath *f = [UIBezierPath bezierPath];
        double lw = 3.4 * k;
        if (i == 0) {           // Phone: handset crescent + ear/mouth bars
            lw = 6.6 * k;
            [s moveToPoint:CGPointMake(14*k, 10*k)];
            [s addCurveToPoint:CGPointMake(38*k, 34*k)
                 controlPoint1:CGPointMake(14*k, 24*k) controlPoint2:CGPointMake(24*k, 34*k)];
            [s moveToPoint:CGPointMake(9*k, 10*k)];
            [s addLineToPoint:CGPointMake(19*k, 10*k)];
            [s moveToPoint:CGPointMake(38*k, 29*k)];
            [s addLineToPoint:CGPointMake(38*k, 39*k)];
        } else if (i == 1) {    // Safari: compass ring + needle
            [s appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(8*k, 8*k, 32*k, 32*k)]];
            [f moveToPoint:CGPointMake(33*k, 15*k)];
            [f addLineToPoint:CGPointMake(27.5*k, 27.5*k)];
            [f addLineToPoint:CGPointMake(15*k, 33*k)];
            [f addLineToPoint:CGPointMake(20.5*k, 20.5*k)];
            [f closePath];
        } else if (i == 2) {    // Messages: speech bubble + tail + dots
            [s appendPath:[UIBezierPath bezierPathWithRoundedRect:CGRectMake(8*k, 10*k, 32*k, 25*k)
                                                     cornerRadius:9*k]];
            [s moveToPoint:CGPointMake(16*k, 34.5*k)];
            [s addLineToPoint:CGPointMake(13*k, 42*k)];
            [s addLineToPoint:CGPointMake(24*k, 35*k)];
            for (int d = 0; d < 3; d++)
                [f appendPath:[UIBezierPath bezierPathWithOvalInRect:
                    CGRectMake((13.7 + d * 8)*k, 20.2*k, 4.6*k, 4.6*k)]];
        } else {                // Music: eighth note
            lw = 3.6 * k;
            [s moveToPoint:CGPointMake(31*k, 33*k)];
            [s addLineToPoint:CGPointMake(31*k, 11*k)];
            [f appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(16*k, 29*k, 15*k, 10.5*k)]];
            [f moveToPoint:CGPointMake(31*k, 11*k)];
            [f addCurveToPoint:CGPointMake(39*k, 22*k)
                 controlPoint1:CGPointMake(37*k, 12*k) controlPoint2:CGPointMake(40*k, 16*k)];
            [f addCurveToPoint:CGPointMake(31*k, 14.5*k)
                 controlPoint1:CGPointMake(37*k, 17*k) controlPoint2:CGPointMake(34*k, 15*k)];
            [f closePath];
        }
        [gIconStroke[i] setPath:[s CGPath]];
        [gIconStroke[i] setLineWidth:lw];
        [gIconFill[i] setPath:[f CGPath]];
    }
}

// ---- drawn battery glyph (30x15) ----
static void ZGDrawBattery(int pct, NSInteger state) {
    if (pct == gLastBattPct && state == gLastBattState && pBlurStyle == gLastBlurStyle) return;
    gLastBattPct = pct; gLastBattState = (int)state;
    UIBezierPath *o = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(0.75, 1.5, 24, 12) cornerRadius:3.5];
    [o appendPath:[UIBezierPath bezierPathWithRoundedRect:CGRectMake(26, 5, 2.5, 5) cornerRadius:1.2]];
    [gBattOutline setPath:[o CGPath]];
    [gBattOutline setLineWidth:1.2];
    [gBattOutline setStrokeColor:[ZGTextColor() CGColor]];
    [gBattOutline setFillColor:[[UIColor clearColor] CGColor]];
    double lvl = pct < 0 ? 0 : pct / 100.0;
    UIBezierPath *fill = [UIBezierPath bezierPathWithRoundedRect:
        CGRectMake(2.5, 3.25, 20.5 * lvl, 8.5) cornerRadius:2];
    [gBattFill setPath:[fill CGPath]];
    id fc = (state == 2 || state == 3) ? ZGC(0.2, 0.82, 0.4, 1)
          : (pct >= 0 && pct <= 20) ? ZGC(1, 0.3, 0.28, 1) : ZGTextColor();
    [gBattFill setFillColor:[fc CGColor]];
    UIBezierPath *bolt = [UIBezierPath bezierPath];
    if (state == 2 || state == 3) {
        [bolt moveToPoint:CGPointMake(14, 2)];
        [bolt addLineToPoint:CGPointMake(9.5, 8.5)];
        [bolt addLineToPoint:CGPointMake(12.5, 8.5)];
        [bolt addLineToPoint:CGPointMake(11, 13)];
        [bolt addLineToPoint:CGPointMake(16.5, 6.5)];
        [bolt addLineToPoint:CGPointMake(13.5, 6.5)];
        [bolt closePath];
    }
    [gBattBolt setPath:[bolt CGPath]];
    [gBattBolt setFillColor:[ZGC(1, 1, 1, 0.95) CGColor]];
}

// ---- glass panel chrome: shadow box > clipped blur + sheen + highlight + content ----
static void ZGLayoutPanel(UIView *box, UIView *clip, UIVisualEffectView *blur,
                          UIView *sheen, UIView *hi, UIView *content,
                          double w, double h, double corner) {
    CGRect full = CGRectMake(0, 0, w, h);
    [clip setFrame:full];
    [blur setFrame:full];
    [content setFrame:full];
    [[clip layer] setCornerRadius:corner];
    [[clip layer] setMasksToBounds:YES];
    [[clip layer] setBorderWidth:0.8];
    [[clip layer] setBorderColor:[(ZGIsLight() ? ZGC(0, 0, 0, 0.14) : ZGC(1, 1, 1, 0.3)) CGColor]];
    [blur setAlpha:(CGFloat)pOpacity];
    [sheen setFrame:CGRectMake(0, 0, w, h * 0.5)];
    [sheen setBackgroundColor:ZGC(1, 1, 1, ZGIsLight() ? 0.18 : 0.08)];
    [hi setFrame:CGRectMake(16, 1.5, w - 32, 1.5)];   // specular top highlight
    [hi setBackgroundColor:ZGC(1, 1, 1, ZGIsLight() ? 0.7 : 0.5)];
    [[hi layer] setCornerRadius:0.75];
    [[box layer] setShadowColor:[[UIColor blackColor] CGColor]];
    [[box layer] setShadowOpacity:0.32];
    [[box layer] setShadowRadius:16];
    [[box layer] setShadowOffset:CGSizeMake(0, 7)];
    [[box layer] setShadowPath:[[UIBezierPath bezierPathWithRoundedRect:full
                                                           cornerRadius:corner] CGPath]];
}

// ---- springy appear (manual spring, timer runs only while animating) ----
static void ZGApplyAppear(UIView *box, double p, double dirY) {
    double scale = 0.84 + 0.16 * p;
    CGAffineTransform t;
    t.a = scale; t.b = 0; t.c = 0; t.d = scale;
    t.tx = 0; t.ty = (1 - p) * dirY;
    [box setTransform:t];
    double a = p * 1.4; if (a > 1) a = 1; if (a < 0) a = 0;
    [box setAlpha:(CGFloat)a];
}
static void ZGResetAppear(UIView *box) {
    CGAffineTransform t; t.a = 1; t.b = 0; t.c = 0; t.d = 1; t.tx = 0; t.ty = 0;
    [box setTransform:t];
    [box setAlpha:1];
}
@interface ZGlassTicker : NSObject
- (void)tick:(id)timer;
- (void)animTick:(id)timer;
@end
static ZGlassTicker *gTicker = nil;
static void ZGStartAppear(BOOL dock) {
    if (dock) { gDockP = 0; gDockV = 0; gDockAnim = YES; ZGApplyAppear(gDockBox, 0, 26); }
    else      { gTopP = 0;  gTopV = 0;  gTopAnim = YES;  ZGApplyAppear(gTopBox, 0, -18); }
    if (!gAnimTimer)
        gAnimTimer = [NSTimer scheduledTimerWithTimeInterval:1.0/60.0 target:gTicker
                                                     selector:sel_registerName("animTick:")
                                                     userInfo:nil repeats:YES];
}
static BOOL ZGStepSpring(double *p, double *v) {   // returns YES when settled
    double dt = 1.0 / 60.0;
    *v += ((1 - *p) * 170 - *v * 15) * dt;         // underdamped: gentle overshoot
    *p += *v * dt;
    double d = 1 - *p; if (d < 0) d = -d;
    double av = *v; if (av < 0) av = -av;
    return d < 0.001 && av < 0.01;
}

// ---- layout + content refresh (1s tick and every prefs change) ----
static void ZGUpdate(void) {
    if (!gDockWin || !gTopWin) return;
    CGRect screen = [[UIScreen mainScreen] bounds];
    CGFloat W = screen.size.width, H = screen.size.height;
    BOOL landscape = W > H;
    BOOL dockVisible = pEnabled && pShowDock && !landscape;
    BOOL topVisible = pEnabled && pShowTop && !landscape;
    [gDockWin setHidden:!dockVisible];
    [gTopWin setHidden:!topVisible];
    if (dockVisible && !gDockWasVisible) ZGStartAppear(YES);
    if (topVisible && !gTopWasVisible) ZGStartAppear(NO);
    gDockWasVisible = dockVisible;
    gTopWasVisible = topVisible;
    if (!dockVisible && !topVisible) return;

    if (pBlurStyle != gLastBlurStyle) {
        id effect = [UIBlurEffect effectWithStyle:ZGBlurEffectStyle()];
        [gDockBlur setEffect:effect];
        [gTopBlur setEffect:effect];
        gLastBattPct = -2;   // battery outline colour depends on light/dark
    }

    // dock
    if (dockVisible) {
        double dockW = (W - 28) * pDockWidth;
        double dockH = pShowLabels ? 92 : 76;
        ZGSetFrame(gDockWin, CGRectMake((W - dockW) / 2 - ZG_MARGIN,
                                        H - pDockBottom - dockH - ZG_MARGIN,
                                        dockW + 2 * ZG_MARGIN, dockH + 2 * ZG_MARGIN),
                   &gDockWinFrame);
        ZGSetFrame(gDockBox, CGRectMake(ZG_MARGIN, ZG_MARGIN, dockW, dockH), &gDockBoxFrame);
        double corner = pDockCorner > dockH / 2 ? dockH / 2 : pDockCorner;
        ZGLayoutPanel(gDockBox, gDockClip, gDockBlur, gDockSheen, gDockHi, gDockContent,
                      dockW, dockH, corner);
        double slot = dockW / 4.0;
        double bubble = slot - 12; if (bubble > 56) bubble = 56; if (bubble < 40) bubble = 40;
        double bubbleY = (dockH - bubble - (pShowLabels ? 16 : 0)) / 2;
        id iconCol = ZGIconColor();
        for (int i = 0; i < 4; i++) {
            [gBubbles[i] setFrame:CGRectMake(i * slot + (slot - bubble) / 2, bubbleY, bubble, bubble)];
            [gBubbles[i] setBackgroundColor:ZGIsLight() ? ZGC(0, 0, 0, 0.07) : ZGC(1, 1, 1, 0.16)];
            [[gBubbles[i] layer] setCornerRadius:bubble * 0.32];
            [gIconStroke[i] setStrokeColor:[iconCol CGColor]];
            [gIconFill[i] setFillColor:[iconCol CGColor]];
            [gLabels[i] setHidden:!pShowLabels];
            [gLabels[i] setFrame:CGRectMake(i * slot, bubbleY + bubble + 3, slot, 13)];
            [gLabels[i] setTextColor:ZGTextColor()];
        }
        ZGDrawIcons(bubble);
    }

    // top bar
    if (topVisible) {
        double topW = W - 28, topH = pTopHeight;
        ZGSetFrame(gTopWin, CGRectMake(14 - ZG_MARGIN, pTopY - ZG_MARGIN,
                                       topW + 2 * ZG_MARGIN, topH + 2 * ZG_MARGIN),
                   &gTopWinFrame);
        ZGSetFrame(gTopBox, CGRectMake(ZG_MARGIN, ZG_MARGIN, topW, topH), &gTopBoxFrame);
        double corner = topH / 2; if (corner > 26) corner = 26;
        ZGLayoutPanel(gTopBox, gTopClip, gTopBlur, gTopSheen, gTopHi, gTopContent,
                      topW, topH, corner);

        time_t now = time(0);
        struct tm *lt = localtime(&now);
        char buf[64];
        if (pClock24h) {
            snprintf(buf, sizeof(buf), "%02d:%02d", lt->tm_hour, lt->tm_min);
        } else {
            int h12 = lt->tm_hour % 12; if (h12 == 0) h12 = 12;
            snprintf(buf, sizeof(buf), "%d:%02d %s", h12, lt->tm_min,
                     lt->tm_hour < 12 ? "AM" : "PM");
        }
        [gClock setText:[NSString stringWithUTF8String:buf]];
        [gClock setTextColor:ZGTextColor()];
        const char *days[7] = {"Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"};
        const char *months[12] = {"Jan", "Feb", "Mar", "Apr", "May", "Jun",
                                  "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"};
        snprintf(buf, sizeof(buf), "%s %d %s", days[lt->tm_wday], lt->tm_mday,
                 months[lt->tm_mon]);
        [gDate setText:[NSString stringWithUTF8String:buf]];
        [gDate setTextColor:ZGIsLight() ? ZGC(0.08, 0.08, 0.1, 0.65) : ZGC(1, 1, 1, 0.8)];
        [gDate setHidden:!pShowDate];
        if (pShowDate && topH >= 44) {          // two-line: clock over date
            [gClock setFrame:CGRectMake(18, topH / 2 - 25, 150, 28)];
            [gDate setFrame:CGRectMake(19, topH / 2 + 3, 150, 15)];
        } else {                                 // single line, date beside clock
            [gClock setFrame:CGRectMake(18, (topH - 28) / 2, 130, 28)];
            [gDate setFrame:CGRectMake(132, (topH - 15) / 2, 110, 15)];
        }

        UIDevice *dev = [UIDevice currentDevice];
        [dev setBatteryMonitoringEnabled:YES];
        float lvl = [dev batteryLevel];
        NSInteger state = [dev batteryState];
        int pct = lvl >= 0 ? (int)(lvl * 100 + 0.5f) : -1;
        [gBattView setHidden:!pShowBattery];
        [gBattPct setHidden:!pShowBattery];
        if (pShowBattery) {
            [gBattView setFrame:CGRectMake(topW - 16 - 30, (topH - 15) / 2, 30, 15)];
            [gBattPct setFrame:CGRectMake(topW - 16 - 30 - 50, (topH - 18) / 2, 44, 18)];
            if (pct >= 0) snprintf(buf, sizeof(buf), "%d%%", pct);
            else snprintf(buf, sizeof(buf), "--%%");
            [gBattPct setText:[NSString stringWithUTF8String:buf]];
            [gBattPct setTextColor:ZGTextColor()];
            ZGDrawBattery(pct, state);
        }
    }
    gLastBlurStyle = pBlurStyle;
}

@implementation ZGlassTicker
- (void)tick:(id)timer { (void)timer; @try { ZGUpdate(); } @catch (id e) {} }
- (void)animTick:(id)timer {
    (void)timer;
    @try {
        if (gDockAnim) {
            if (ZGStepSpring(&gDockP, &gDockV)) { gDockAnim = NO; ZGResetAppear(gDockBox); }
            else ZGApplyAppear(gDockBox, gDockP, 26);
        }
        if (gTopAnim) {
            if (ZGStepSpring(&gTopP, &gTopV)) { gTopAnim = NO; ZGResetAppear(gTopBox); }
            else ZGApplyAppear(gTopBox, gTopP, -18);
        }
        if (!gDockAnim && !gTopAnim && gAnimTimer) {
            [gAnimTimer invalidate];
            gAnimTimer = nil;
        }
    } @catch (id e) {}
}
@end

// ---- creation (once; windows are panel-sized, never full-screen) ----
static UIWindow *ZGMakeWindow(CGRect frame) {
    UIWindow *win = [[UIWindow alloc] initWithFrame:frame];
    @try {
        id kw = [[UIApplication sharedApplication] keyWindow];
        if (kw) [win setWindowScene:[kw windowScene]];
    } @catch (id e) {}
    [win setWindowLevel:9999.0];   // above Lock Screen, below island tweaks
    [win setBackgroundColor:[UIColor clearColor]];
    [win setUserInteractionEnabled:NO];
    UIViewController *vc = [[UIViewController alloc] init];
    [[vc view] setBackgroundColor:[UIColor clearColor]];
    [[vc view] setUserInteractionEnabled:NO];
    [win setRootViewController:vc];
    [win setHidden:YES];
    return win;
}
static UIView *ZGMakeBox(UIWindow *win, BOOL isDock) {
    UIView *box = [[UIView alloc] initWithFrame:CGRectMake(ZG_MARGIN, ZG_MARGIN, 100, 50)];
    [box setBackgroundColor:[UIColor clearColor]];
    [box setUserInteractionEnabled:NO];
    [[box layer] setMasksToBounds:NO];   // shadow lives on the box
    UIView *clip = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 100, 50)];
    [clip setBackgroundColor:[UIColor clearColor]];
    [clip setUserInteractionEnabled:NO];
    UIVisualEffectView *blur = [[UIVisualEffectView alloc]
        initWithEffect:[UIBlurEffect effectWithStyle:ZGBlurEffectStyle()]];
    [blur setUserInteractionEnabled:NO];
    UIView *sheen = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 100, 25)];
    [sheen setUserInteractionEnabled:NO];
    UIView *hi = [[UIView alloc] initWithFrame:CGRectMake(16, 1.5, 68, 1.5)];
    [hi setUserInteractionEnabled:NO];
    UIView *content = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 100, 50)];
    [content setBackgroundColor:[UIColor clearColor]];
    [content setUserInteractionEnabled:NO];
    [clip addSubview:blur];
    [clip addSubview:sheen];
    [clip addSubview:hi];
    [clip addSubview:content];
    [box addSubview:clip];
    [[[win rootViewController] view] addSubview:box];
    if (isDock) {
        gDockClip = clip; gDockBlur = blur; gDockSheen = sheen;
        gDockHi = hi; gDockContent = content;
    } else {
        gTopClip = clip; gTopBlur = blur; gTopSheen = sheen;
        gTopHi = hi; gTopContent = content;
    }
    return box;
}
static CAShapeLayer *ZGMakeShape(id parentLayer) {
    CAShapeLayer *l = [CAShapeLayer layer];
    [l setFillColor:[[UIColor clearColor] CGColor]];
    [l setStrokeColor:[[UIColor clearColor] CGColor]];
    [l setLineCap:[NSString stringWithUTF8String:"round"]];
    [l setLineJoin:[NSString stringWithUTF8String:"round"]];
    [parentLayer addSublayer:l];
    return l;
}

static void ZGCreateInner(void);
static void ZGCreateOverlay(void *ctx) {
    (void)ctx;
    @try { ZGCreateInner(); } @catch (id e) { if (!gDockWin) gTopWin = nil; }
}
static void ZGCreateInner(void) {
    if (gDockWin) { ZGUpdate(); return; }
    CGRect screen = [[UIScreen mainScreen] bounds];
    CGFloat W = screen.size.width, H = screen.size.height;
    double dockW = (W - 28) * pDockWidth, dockH = pShowLabels ? 92 : 76;
    gDockWin = ZGMakeWindow(CGRectMake((W - dockW) / 2 - ZG_MARGIN,
                                       H - pDockBottom - dockH - ZG_MARGIN,
                                       dockW + 2 * ZG_MARGIN, dockH + 2 * ZG_MARGIN));
    gTopWin = ZGMakeWindow(CGRectMake(14 - ZG_MARGIN, pTopY - ZG_MARGIN,
                                      W - 28 + 2 * ZG_MARGIN, pTopHeight + 2 * ZG_MARGIN));
    gDockBox = ZGMakeBox(gDockWin, YES);
    gTopBox = ZGMakeBox(gTopWin, NO);
    gLastBlurStyle = pBlurStyle;

    const char *names[4] = {"Phone", "Safari", "Messages", "Music"};
    for (int i = 0; i < 4; i++) {
        gBubbles[i] = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 56, 56)];
        [gBubbles[i] setUserInteractionEnabled:NO];
        [[gBubbles[i] layer] setMasksToBounds:YES];
        gIconStroke[i] = ZGMakeShape([gBubbles[i] layer]);
        gIconFill[i] = ZGMakeShape([gBubbles[i] layer]);
        [gDockContent addSubview:gBubbles[i]];
        gLabels[i] = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 60, 13)];
        [gLabels[i] setText:[NSString stringWithUTF8String:names[i]]];
        [gLabels[i] setFont:[UIFont systemFontOfSize:10 weight:0.3]];
        [gLabels[i] setTextAlignment:1];
        [gLabels[i] setUserInteractionEnabled:NO];
        [gDockContent addSubview:gLabels[i]];
    }

    gClock = [[UILabel alloc] initWithFrame:CGRectMake(18, 4, 150, 28)];
    [gClock setFont:[UIFont systemFontOfSize:21 weight:0.5]];
    [gClock setUserInteractionEnabled:NO];
    [gTopContent addSubview:gClock];
    gDate = [[UILabel alloc] initWithFrame:CGRectMake(19, 30, 150, 15)];
    [gDate setFont:[UIFont systemFontOfSize:11.5 weight:0.3]];
    [gDate setUserInteractionEnabled:NO];
    [gTopContent addSubview:gDate];
    gBattPct = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 44, 18)];
    [gBattPct setFont:[UIFont systemFontOfSize:13 weight:0.4]];
    [gBattPct setTextAlignment:2];
    [gBattPct setUserInteractionEnabled:NO];
    [gTopContent addSubview:gBattPct];
    gBattView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 30, 15)];
    [gBattView setBackgroundColor:[UIColor clearColor]];
    [gBattView setUserInteractionEnabled:NO];
    gBattOutline = ZGMakeShape([gBattView layer]);
    gBattFill = ZGMakeShape([gBattView layer]);
    gBattBolt = ZGMakeShape([gBattView layer]);
    [gTopContent addSubview:gBattView];

    gTicker = [[ZGlassTicker alloc] init];
    [NSTimer scheduledTimerWithTimeInterval:1.0 target:gTicker
                                   selector:sel_registerName("tick:")
                                   userInfo:nil repeats:YES];
    ZGUpdate();   // unhides + springy appear
}

static void ZGPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    ZGLoadPrefs();
    dispatch_async_f(&_dispatch_main_q, 0, ZGCreateOverlay);
}

__attribute__((constructor))
static void ZGlassInit(void) {
    ZGLoadPrefs();
    CFStringRef name = ZGStr("com.ztr.zglass/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                    0, ZGPrefsChanged, name, 0, 4);
    CFRelease(name);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZGCreateOverlay);
}
