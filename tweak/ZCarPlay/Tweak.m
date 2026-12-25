void *memcpy(void *, const void *, unsigned long);
// No startup window; stage only from Settings toggle; close chip +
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
- (BOOL)openURL:(id)u;
@end
@interface NSURL : NSObject
+ (id)URLWithString:(id)s;
@end
@interface UIDevice : NSObject
+ (id)currentDevice;
- (void)setBatteryMonitoringEnabled:(BOOL)e;
- (float)batteryLevel;
- (long)batteryState;
@end
@interface UIView (ZFT)
- (void)setTransform:(CGAffineTransform)t;
- (BOOL)hidden;
- (void)setCenter:(CGPoint)c;
@end
@interface UILabel (ZFT)
- (void)setAdjustsFontSizeToFitWidth:(BOOL)a;
- (void)setMinimumScaleFactor:(CGFloat)f;
@end
@interface UIScreen (ZFT)
- (void)setBrightness:(CGFloat)b;
- (CGFloat)brightness;
@end
@interface NSTimer : NSObject
+ (id)scheduledTimerWithTimeInterval:(double)ti target:(id)t selector:(SEL)s userInfo:(id)u repeats:(BOOL)r;
- (void)invalidate;
@end
#endif

// ZCarPlay 1.0.0 by taym/ZTR. iPhone as a CarPlay-style tablet
// dashboard in SpringBoard: landscape split-view cards, real app
// launching, now-playing controls, clock/battery/brightness.
// HONEST LIMIT: an iPhone cannot be a real CarPlay head-unit
// receiver (that needs the CarPlay protocol + car hardware). This
// is the deepest on-device CarPlay-style dashboard possible: it
// launches the real system apps, it does not fake being a car.
// No window at startup; dashboard only from Settings (or beta
// charger-plug auto-open, default OFF); close chip + auto-off.
typedef const void *CFStringRef;
typedef const void *CFTypeRef;
char *strncpy(char *, const char *, unsigned long);
long time(long *);
CFStringRef CFStringCreateWithCString(const void *alloc, const char *cStr, unsigned int encoding);
CFTypeRef CFPreferencesCopyAppValue(CFStringRef key, CFStringRef appID);
void CFRelease(CFTypeRef cf);
const void *CFNotificationCenterGetDarwinNotifyCenter(void);
typedef void (*CFNotificationCallback)(const void *center, void *observer, CFStringRef name, const void *object, const void *userInfo);
void CFNotificationCenterAddObserver(const void *center, void *observer, CFNotificationCallback callback, CFStringRef name, const void *object, NSInteger suspensionBehavior);
extern void *_dispatch_main_q;
typedef void (*dispatch_function_t)(void *);
void dispatch_async_f(void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZCStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }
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
static BOOL RBool(id o, const char *s) {
    if (!o) return NO; SEL q = sel_registerName(s);
    if (![o respondsToSelector:q]) return NO;
    return ((BOOL (*)(id, SEL))objc_msgSend)(o, q);
}

// ---- preferences ----
static BOOL pEnabled = YES, pOpen = NO;
static BOOL pShowMap = YES, pShowMusic = YES, pShowApps = YES, p24h = YES;
static BOOL pMaxBright = NO, pKeepAwakeHint = YES;
static long pTheme = 0, pAccent = 0, pLayout = 0;
static double pIconSize = 64, pAutoOff = 30, pRadius = 22;
static double ZCClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZCPref(const char *key) {
    CFStringRef d = ZCStr("com.ztr.zcarplay"), k = ZCStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d); return v;
}
static BOOL ZCBool(const char *key, BOOL def) {
    CFTypeRef v = ZCPref(key); if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZCNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZCPref(key); if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZCClamp(r, lo, hi);
}
static void ZCLoadPrefs(void) {
    pEnabled = ZCBool("enabled", YES);
    pOpen = ZCBool("openDashboard", NO);
    pShowMap = ZCBool("showMapCard", YES);
    pShowMusic = ZCBool("showMusicCard", YES);
    pShowApps = ZCBool("showAppGrid", YES);
    p24h = ZCBool("clock24h", YES);
    pMaxBright = ZCBool("maxBrightness", NO);
    pKeepAwakeHint = ZCBool("showHint", YES);
    pTheme = (long)ZCNum("theme", 0, 0, 3);
    pAccent = (long)ZCNum("accent", 0, 0, 5);
    pLayout = (long)ZCNum("layout", 0, 0, 2);
    pIconSize = ZCNum("iconSize", 64, 44, 84);
    pAutoOff = ZCNum("autoOffMinutes", 30, 1, 180);
    pRadius = ZCNum("cornerRadius", 22, 8, 36);
}

// ---- colors ----
static UIColor *ZCC(double r, double g, double b, double a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static UIColor *ZCAccent(void) {
    switch (pAccent) {
        case 1: return ZCC(0.04,0.52,1,1);
        case 2: return ZCC(1,0.58,0.04,1);
        case 3: return ZCC(1,0.25,0.55,1);
        case 4: return ZCC(0.69,0.32,0.87,1);
        case 5: return ZCC(1,1,1,1);
        default: return ZCC(0.19,0.82,0.35,1);
    }
}
static UIColor *ZCBg(void) {
    switch (pTheme) {
        case 1: return ZCC(0.02,0.05,0.12,1);
        case 2: return ZCC(0.08,0.02,0.14,1);
        case 3: return ZCC(0.95,0.95,0.97,1);
        default: return ZCC(0.03,0.03,0.05,1);
    }
}
static UIColor *ZCCard(void) {
    return pTheme == 3 ? ZCC(1,1,1,1) : ZCC(1,1,1,0.09);
}
static UIColor *ZCText(void) { return pTheme == 3 ? ZCC(0.05,0.05,0.08,1) : ZCC(1,1,1,1); }
static UIColor *ZCDim(void) { return pTheme == 3 ? ZCC(0,0,0,0.55) : ZCC(1,1,1,0.6); }

// ---- state ----
static UIWindow *gWin = nil;
static UIView *gDash = nil;
static UILabel *gClock = nil, *gDate = nil, *gBatt = nil, *gTrack = nil, *gArtist = nil, *gPlayGlyph = nil;
static NSTimer *gTimer = nil;
static double gOpenedAt = 0, gSavedBright = -1;
static id gHandler = nil;
static void ZCClose(void);
static double ZCNow(void) { return (double)time(0); }

static UILabel *ZCLabel(UIView *host, CGRect f, const char *txt, double size, double weight, UIColor *c, long align) {
    UILabel *l = [[UILabel alloc] initWithFrame:f];
    [l setText:[NSString stringWithUTF8String:txt]];
    [l setTextColor:c];
    [l setFont:[UIFont systemFontOfSize:size weight:weight]];
    [l setTextAlignment:align];
    [l setNumberOfLines:2];
    [l setAdjustsFontSizeToFitWidth:YES];
    [l setMinimumScaleFactor:0.4];
    [l setUserInteractionEnabled:NO];
    [host addSubview:l];
    return l;
}
static UIView *ZCCardView(UIView *host, CGRect f) {
    UIView *v = [[UIView alloc] initWithFrame:f];
    [v setBackgroundColor:ZCCard()];
    [[v layer] setCornerRadius:pRadius];
    [[v layer] setMasksToBounds:YES];
    [[v layer] setBorderWidth:0.5];
    [[v layer] setBorderColor:[ZCC(1,1,1,pTheme == 3 ? 0.08 : 0.14) CGColor]];
    [host addSubview:v];
    return v;
}
static void ZCTap(UIView *v, const char *action, long tag) {
    [v setTag:tag];
    [v addGestureRecognizer:[[UITapGestureRecognizer alloc]
        initWithTarget:gHandler action:sel_registerName(action)]];
}

// app grid: name, url scheme, r,g,b, glyph letter(s)
typedef struct { const char *name; const char *url; double r, g, b; const char *glyph; } ZCApp;
static const ZCApp kApps[] = {
    {"Maps", "maps://", 0.20,0.78,0.35, "M"},
    {"Phone", "tel://", 0.19,0.82,0.35, "P"},
    {"Messages", "sms://", 0.19,0.82,0.35, "S"},
    {"Music", "music://", 0.98,0.18,0.32, "N"},
    {"Safari", "https://", 0.04,0.52,1.00, "W"},
    {"Mail", "mailto:", 0.04,0.52,1.00, "@"},
    {"Photos", "photos-redirect://", 1.00,0.80,0.15, "O"},
    {"Settings", "prefs:root=", 0.55,0.55,0.58, "G"},
    {"Clock", "clock-alarm://", 0.05,0.05,0.08, "C"},
    {"Weather", "weather://", 0.20,0.65,1.00, "S"},
    {"WhatsApp", "whatsapp://", 0.15,0.75,0.35, "WA"},
    {"Spotify", "spotify://", 0.12,0.80,0.35, "SP"},
};
#define ZC_APP_COUNT 12

static void ZCBuildDash(void) {
    CGRect scr = [[UIScreen mainScreen] bounds];
    double SW = scr.size.width, SH = scr.size.height;
    BOOL portrait = SH > SW;
    double W = portrait ? SH : SW;   // dashboard is landscape
    double H = portrait ? SW : SH;
    if (!gWin) {
        gWin = [[UIWindow alloc] initWithFrame:scr];
        [gWin setWindowLevel:2000];
        UIViewController *vc = [[UIViewController alloc] init];
        [gWin setRootViewController:vc];
        @try {
            id kw = [[UIApplication sharedApplication] keyWindow];
            id scene = kw ? RMsg(kw, "windowScene") : nil;
            if (scene) [gWin setWindowScene:scene];
            SEL sec = sel_registerName("_setSecure:");
            if ([gWin respondsToSelector:sec])
                ((void (*)(id, SEL, BOOL))objc_msgSend)(gWin, sec, YES);
        } @catch (id e) {}
    }
    UIView *root = [[gWin rootViewController] view];
    [root setBackgroundColor:ZCBg()];
    id subs = [root subviews];
    long n = subs ? (long)((NSUInteger (*)(id, SEL))objc_msgSend)(subs, sel_registerName("count")) : 0;
    for (long i = n - 1; i >= 0; i--)
        RMsg(((id (*)(id, SEL, NSUInteger))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), (NSUInteger)i), "removeFromSuperview");

    gDash = [[UIView alloc] initWithFrame:CGRectMake(0, 0, W, H)];
    [gDash setBackgroundColor:ZCBg()];
    if (portrait) {
        // force landscape content: rotate +90, center on screen
        [gDash setCenter:CGPointMake(SW / 2, SH / 2)];
        CGAffineTransform t = {0, 1, -1, 0, 0, 0};
        [gDash setTransform:t];
    }
    [root addSubview:gDash];

    // status bar
    gClock = ZCLabel(gDash, CGRectMake(18, 8, 160, 34), "--:--", 26, 0.8, ZCText(), 0);
    ZCLabel(gDash, CGRectMake(W/2 - 90, 12, 180, 28), "ZCarPlay", 17, 0.8, ZCAccent(), 1);
    gBatt = ZCLabel(gDash, CGRectMake(W - 190, 10, 110, 30), "--%", 17, 0.7, ZCText(), 2);
    UIView *close = [[UIView alloc] initWithFrame:CGRectMake(W - 62, 6, 44, 44)];
    [close setBackgroundColor:ZCAccent()];
    [[close layer] setCornerRadius:22];
    [[close layer] setMasksToBounds:YES];
    ZCLabel(close, CGRectMake(0, 7, 44, 30), "X", 20, 0.8, ZCC(1,1,1,1), 1);
    ZCTap(close, "closeTap:", 0);
    [gDash addSubview:close];

    double top = 58, pad = 14;
    double bodyH = H - top - pad;
    // layout 0 split (map+music left, apps right), 1 grid only, 2 cards only
    double leftW = (pLayout == 1) ? 0 : (W - pad * 3) * 0.52;
    double rightX = pad + leftW + (leftW > 0 ? pad : 0);
    double rightW = W - rightX - pad;

    if (pLayout != 1) {
        double cardH = (bodyH - pad) / 2;
        if (pShowMap) {
            UIView *map = ZCCardView(gDash, CGRectMake(pad, top, leftW, cardH));
            // drawn roads
            for (int i = 0; i < 4; i++) {
                CAShapeLayer *road = [CAShapeLayer layer];
                [road setFrame:CGRectMake(0, 0, leftW, cardH)];
                [road setStrokeColor:[ZCC(1,1,1,pTheme == 3 ? 0.25 : 0.30) CGColor]];
                [road setFillColor:[ZCC(0,0,0,0) CGColor]];
                [road setLineWidth:i == 0 ? 10 : 5];
                [road setLineCap:[NSString stringWithUTF8String:"round"]];
                UIBezierPath *p = [UIBezierPath bezierPath];
                [p moveToPoint:CGPointMake(-10, cardH * (0.25 + 0.2 * i))];
                [p addCurveToPoint:CGPointMake(leftW + 10, cardH * (0.15 + 0.22 * i))
                      controlPoint1:CGPointMake(leftW * 0.35, cardH * (0.7 - 0.15 * i))
                      controlPoint2:CGPointMake(leftW * 0.65, cardH * (0.05 + 0.2 * i))];
                [road setPath:[p CGPath]];
                [[map layer] addSublayer:road];
            }
            // route + pin
            CAShapeLayer *route = [CAShapeLayer layer];
            [route setFrame:CGRectMake(0, 0, leftW, cardH)];
            [route setStrokeColor:[ZCAccent() CGColor]];
            [route setFillColor:[ZCC(0,0,0,0) CGColor]];
            [route setLineWidth:6];
            [route setLineCap:[NSString stringWithUTF8String:"round"]];
            UIBezierPath *rp = [UIBezierPath bezierPath];
            [rp moveToPoint:CGPointMake(leftW * 0.12, cardH * 0.82)];
            [rp addCurveToPoint:CGPointMake(leftW * 0.55, cardH * 0.45)
                  controlPoint1:CGPointMake(leftW * 0.35, cardH * 0.85)
                  controlPoint2:CGPointMake(leftW * 0.38, cardH * 0.42)];
            [rp addCurveToPoint:CGPointMake(leftW * 0.84, cardH * 0.24)
                  controlPoint1:CGPointMake(leftW * 0.70, cardH * 0.48)
                  controlPoint2:CGPointMake(leftW * 0.72, cardH * 0.22)];
            [route setPath:[rp CGPath]];
            [[map layer] addSublayer:route];
            UIView *pin = [[UIView alloc] initWithFrame:CGRectMake(leftW * 0.84 - 11, cardH * 0.24 - 11, 22, 22)];
            [pin setBackgroundColor:ZCC(1,0.23,0.19,1)];
            [[pin layer] setCornerRadius:11];
            [[pin layer] setBorderWidth:3];
            [[pin layer] setBorderColor:[ZCC(1,1,1,1) CGColor]];
            [map addSubview:pin];
            ZCLabel(map, CGRectMake(16, 10, leftW - 32, 30), "Maps", 20, 0.8, ZCText(), 0);
            ZCLabel(map, CGRectMake(16, cardH - 36, leftW - 32, 26), "Tap to open real Maps navigation", 14, 0.5, ZCDim(), 0);
            ZCTap(map, "appTap:", 0);
        }
        if (pShowMusic) {
            double my = top + cardH + pad;
            UIView *mus = ZCCardView(gDash, CGRectMake(pad, my, leftW, cardH));
            UIView *disc = [[UIView alloc] initWithFrame:CGRectMake(16, 16, 64, 64)];
            [disc setBackgroundColor:ZCC(0.98,0.18,0.32,1)];
            [[disc layer] setCornerRadius:14];
            [[disc layer] setMasksToBounds:YES];
            ZCLabel(disc, CGRectMake(0, 14, 64, 36), "N", 30, 0.9, ZCC(1,1,1,1), 1);
            [mus addSubview:disc];
            gTrack = ZCLabel(mus, CGRectMake(94, 18, leftW - 110, 30), "Not Playing", 19, 0.8, ZCText(), 0);
            gArtist = ZCLabel(mus, CGRectMake(94, 48, leftW - 110, 26), "Tap play or open Music", 15, 0.5, ZCDim(), 0);
            // transport: prev / play-pause / next
            const char *glyphs[3] = {"|<<", ">", ">>|"};
            for (int i = 0; i < 3; i++) {
                double bw = 64, bx = (leftW - bw * 3 - 24) / 2 + i * (bw + 12);
                UIView *b = [[UIView alloc] initWithFrame:CGRectMake(bx, cardH - 66, bw, 52)];
                [b setBackgroundColor:i == 1 ? ZCAccent() : ZCCard()];
                [[b layer] setCornerRadius:26];
                [[b layer] setMasksToBounds:YES];
                UILabel *gl = ZCLabel(b, CGRectMake(0, 10, bw, 32), glyphs[i], 20, 0.9,
                                      i == 1 ? ZCC(1,1,1,1) : ZCText(), 1);
                if (i == 1) gPlayGlyph = gl;
                ZCTap(b, "mediaTap:", i);
                [mus addSubview:b];
            }
        }
    }

    if (pLayout != 2 && pShowApps) {
        // clock/date + brightness card on top of grid column
        double infoH = 86;
        UIView *info = ZCCardView(gDash, CGRectMake(rightX, top, rightW, infoH));
        gDate = ZCLabel(info, CGRectMake(16, 10, rightW - 32, 30), "Today", 19, 0.8, ZCText(), 0);
        ZCLabel(info, CGRectMake(16, 42, 130, 26), "Brightness", 14, 0.5, ZCDim(), 0);
        for (int i = 0; i < 2; i++) {
            UIView *b = [[UIView alloc] initWithFrame:CGRectMake(rightW - 116 + i * 56, 36, 48, 40)];
            [b setBackgroundColor:ZCCard()];
            [[b layer] setCornerRadius:12];
            [[b layer] setMasksToBounds:YES];
            ZCLabel(b, CGRectMake(0, 5, 48, 30), i == 0 ? "-" : "+", 22, 0.8, ZCText(), 1);
            ZCTap(b, "brightTap:", i);
            [info addSubview:b];
        }
        // app grid
        double gy = top + infoH + pad;
        double gh = H - gy - pad;
        int cols = 4, rows = 3;
        double cellW = rightW / cols, cellH = gh / rows;
        double isz = pIconSize < cellW - 14 ? pIconSize : cellW - 14;
        if (isz > cellH - 26) isz = cellH - 26;
        for (int i = 0; i < ZC_APP_COUNT; i++) {
            int col = i % cols, row = i / cols;
            double cx = rightX + col * cellW, cy = gy + row * cellH;
            UIView *cell = [[UIView alloc] initWithFrame:CGRectMake(cx, cy, cellW, cellH)];
            UIView *icon = [[UIView alloc] initWithFrame:CGRectMake((cellW - isz) / 2, 2, isz, isz)];
            [icon setBackgroundColor:ZCC(kApps[i].r, kApps[i].g, kApps[i].b, 1)];
            [[icon layer] setCornerRadius:isz * 0.24];
            [[icon layer] setMasksToBounds:YES];
            [[icon layer] setShadowColor:[ZCC(0,0,0,1) CGColor]];
            [[icon layer] setShadowOpacity:0.35];
            [[icon layer] setShadowRadius:6];
            [[icon layer] setShadowOffset:CGSizeMake(0, 3)];
            ZCLabel(icon, CGRectMake(0, isz/2 - 16, isz, 32), kApps[i].glyph, isz * 0.42, 0.9, ZCC(1,1,1,1), 1);
            [cell addSubview:icon];
            ZCLabel(cell, CGRectMake(0, isz + 4, cellW, 20), kApps[i].name, 13, 0.6, ZCText(), 1);
            ZCTap(cell, "appTap:", i);
            [gDash addSubview:cell];
        }
    }
    if (pKeepAwakeHint)
        ZCLabel(gDash, CGRectMake(pad, H - 26, W - pad * 2, 20),
                "Rotate phone sideways in a holder. Tap X to exit. Apps open for real.",
                12, 0.5, ZCDim(), 1);
}

static id ZCMedia(void) {
    Class c = objc_getClass("SBMediaController");
    if (!c) return nil;
    return RMsg((id)c, "sharedInstance");
}
static void ZCRefresh(void) {
    @try {
        // C localtime: Foundation stub has no NSDate classes
        long now = time(0);
        struct ZCTm { int sec, min, hour, mday, mon, year, wday, yday, isdst; long gmtoff; const char *zone; };
        struct ZCTm *(*lt)(const long *) = (struct ZCTm *(*)(const long *))dlsym((void *)-2, "localtime");
        if (lt) {
            struct ZCTm *tmv = lt(&now);
            if (tmv) {
                char buf[96];
                if (p24h) snprintf(buf, sizeof(buf), "%02d:%02d", tmv->hour, tmv->min);
                else { int h = tmv->hour % 12; if (!h) h = 12;
                       snprintf(buf, sizeof(buf), "%d:%02d %s", h, tmv->min, tmv->hour < 12 ? "AM" : "PM"); }
                if (gClock) [gClock setText:[NSString stringWithUTF8String:buf]];
                static const char *days[] = {"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
                static const char *mons[] = {"January","February","March","April","May","June","July","August","September","October","November","December"};
                snprintf(buf, sizeof(buf), "%s %d %s", days[tmv->wday % 7], tmv->mday, mons[tmv->mon % 12]);
                if (gDate) [gDate setText:[NSString stringWithUTF8String:buf]];
            }
        }
        UIDevice *d = [UIDevice currentDevice];
        [d setBatteryMonitoringEnabled:YES];
        float lvl = [d batteryLevel];
        long st = [d batteryState]; // 1 unplugged 2 charging 3 full
        if (gBatt && lvl >= 0) {
            char buf[64];
            snprintf(buf, sizeof(buf), "%d%%%s", (int)(lvl * 100 + 0.5),
                     st == 2 ? " charging" : (st == 3 ? " full" : ""));
            [gBatt setText:[NSString stringWithUTF8String:buf]];
        }
        id media = ZCMedia();
        BOOL playing = media && RBool(media, "isPlaying");
        if (gPlayGlyph) [gPlayGlyph setText:[NSString stringWithUTF8String:playing ? "||" : ">"]];
        id info = media ? RMsg(media, "nowPlayingInfo") : nil;
        if (info && gTrack) {
            id title = RMsgId(info, "objectForKey:", [NSString stringWithUTF8String:"title"]);
            id artist = RMsgId(info, "objectForKey:", [NSString stringWithUTF8String:"artist"]);
            if (title) [gTrack setText:title];
            if (artist && gArtist) [gArtist setText:artist];
        }
    } @catch (id e) {}
}
static void ZCTick(void) {
    @try {
        if (!gWin || [gWin hidden]) return;
        if (ZCNow() - gOpenedAt > pAutoOff * 60) { ZCClose(); return; }
        ZCRefresh();
    } @catch (id e) {}
}
static void ZCOpen(void) {
    @try {
        ZCLoadPrefs();
        if (!pEnabled) return;
        ZCBuildDash();
        [gWin setHidden:NO];
        gOpenedAt = ZCNow();
        ZCRefresh();
        if (pMaxBright) {
            UIScreen *s = [UIScreen mainScreen];
            if ([s respondsToSelector:sel_registerName("brightness")]) {
                gSavedBright = [s brightness];
                [s setBrightness:1.0];
            }
        }
        if (!gTimer)
            gTimer = [NSTimer scheduledTimerWithTimeInterval:1.0 target:gHandler
                        selector:sel_registerName("tick:") userInfo:nil repeats:YES];
    } @catch (id e) {}
}
static void ZCClose(void) {
    @try {
        if (gTimer) { [gTimer invalidate]; gTimer = nil; }
        if (gSavedBright >= 0) { [[UIScreen mainScreen] setBrightness:gSavedBright]; gSavedBright = -1; }
        if (gWin) [gWin setHidden:YES];
    } @catch (id e) {}
}
static void ZCOpenMain(void *u) { (void)u; ZCOpen(); }
static void ZCCloseMain(void *u) { (void)u; ZCClose(); }

@interface ZCHandler : NSObject
- (void)closeTap:(id)g;
- (void)tick:(id)t;
- (void)appTap:(id)g;
- (void)mediaTap:(id)g;
- (void)brightTap:(id)g;
@end
@implementation ZCHandler
- (void)closeTap:(id)g { (void)g; ZCClose(); }
- (void)tick:(id)t { (void)t; ZCTick(); }
- (void)appTap:(id)g {
    @try {
        long i = [[g view] tag];
        if (i < 0 || i >= ZC_APP_COUNT) return;
        ZCClose(); // dashboard yields, real app opens
        id url = [NSURL URLWithString:[NSString stringWithUTF8String:kApps[i].url]];
        if (url) [[UIApplication sharedApplication] openURL:url];
    } @catch (id e) {}
}
- (void)mediaTap:(id)g {
    @try {
        long i = [[g view] tag];
        id media = ZCMedia();
        if (!media) return;
        if (i == 0) { SEL q=sel_registerName("changeTrack:"); if([media respondsToSelector:q]) ((void(*)(id,SEL,long))objc_msgSend)(media,q,-1); }
        else if (i == 2) { SEL q=sel_registerName("changeTrack:"); if([media respondsToSelector:q]) ((void(*)(id,SEL,long))objc_msgSend)(media,q,1); }
        else {
            if (RBool(media, "isPlaying")) RMsg(media, "pause");
            else RMsg(media, "play");
        }
        ZCRefresh();
    } @catch (id e) {}
}
- (void)brightTap:(id)g {
    @try {
        UIScreen *s = [UIScreen mainScreen];
        if (![s respondsToSelector:sel_registerName("brightness")]) return;
        double b = [s brightness] + ([[g view] tag] == 1 ? 0.15 : -0.15);
        [s setBrightness:ZCClamp(b, 0.05, 1.0)];
    } @catch (id e) {}
}
@end

static void ZCPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    @try {
        BOOL wasOpen = pOpen;
        ZCLoadPrefs();
        if (!pEnabled || !pOpen) dispatch_async_f(&_dispatch_main_q, 0, ZCCloseMain);
        else if (pOpen && !wasOpen) dispatch_async_f(&_dispatch_main_q, 0, ZCOpenMain);
        else if (pOpen && gWin && ![gWin hidden]) dispatch_async_f(&_dispatch_main_q, 0, ZCOpenMain);
    } @catch (id e) {}
}

__attribute__((constructor))
static void ZCarPlayInit(void) {
    // No window/UI at startup. Dashboard only when user flips
    // Settings > ZCarPlay > Open Dashboard. Beta charger auto-open
    // is default OFF and only adds a battery-state observer.
    @try {
        gHandler = [[ZCHandler alloc] init];
        ZCLoadPrefs();
        CFStringRef name = ZCStr("com.ztr.zcarplay/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                        0, ZCPrefsChanged, name, 0, 4);
        CFRelease(name);
    } @catch (id e) {}
}
