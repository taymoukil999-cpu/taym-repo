// ZBattery Pro 1.0.0 by taym/ZTR. iOS 18-style battery cards injected
// into the ORIGINAL Settings > Battery pane (com.apple.Preferences
// only, never SpringBoard, no startup window: cards are built lazily
// when the Battery pane appears). Ring %, charging state, measured
// time-to-full / time-left estimates, Low Power toggle (guarded
// CDBatterySaver), history graph from samples stored in prefs,
// 20/10/full alerts while Settings is open. All private lookups are
// guarded and fail quietly.
#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <string.h>
#include <stdlib.h>
#include <stdio.h>
#include <time.h>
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
typedef struct objc_method *Method;
SEL sel_registerName(const char *str);
Class objc_getClass(const char *name);
Method class_getInstanceMethod(Class cls, SEL name);
void method_exchangeImplementations(Method m1, Method m2);
const char *object_getClassName(id obj);
id objc_msgSend(id self, SEL op, ...);
unsigned long strlen(const char *);
char *strncpy(char *, const char *, unsigned long);
char *strstr(const char *, const char *);
int snprintf(char *, unsigned long, const char *, ...);
double strtod(const char *, char **);
long strtol(const char *, char **, int);
long time(long *);
double fabs(double);

@interface NSObject { Class isa; }
+ (id)alloc;
- (id)init;
- (BOOL)respondsToSelector:(SEL)s;
@end
@interface NSString : NSObject
+ (id)stringWithUTF8String:(const char *)s;
+ (id)stringWithFormat:(id)fmt, ...;
- (const char *)UTF8String;
- (NSUInteger)length;
- (BOOL)isEqualToString:(id)s;
@end
@interface NSNumber : NSObject
- (BOOL)boolValue;
- (double)doubleValue;
@end
@interface NSBundle : NSObject
+ (id)mainBundle;
- (id)bundleIdentifier;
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
@end
@interface CAShapeLayer : CALayer
+ (id)layer;
- (void)setPath:(void *)p;
- (void)setStrokeColor:(void *)c;
- (void)setFillColor:(void *)c;
- (void)setLineWidth:(CGFloat)w;
- (void)setLineCap:(id)c;
- (void)setStrokeEnd:(CGFloat)e;
@end
@interface UIBezierPath : NSObject
+ (id)bezierPath;
- (void)addArcWithCenter:(CGPoint)c radius:(CGFloat)r startAngle:(CGFloat)a endAngle:(CGFloat)b clockwise:(BOOL)cw;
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
- (id)superview;
- (id)layer;
- (void)setTag:(NSInteger)t;
- (NSInteger)tag;
- (void)bringSubviewToFront:(id)v;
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
@interface UIScreen : NSObject
+ (id)mainScreen;
- (CGRect)bounds;
@end
@interface UIDevice : NSObject
+ (id)currentDevice;
- (void)setBatteryMonitoringEnabled:(BOOL)e;
- (CGFloat)batteryLevel;
- (NSInteger)batteryState;
@end
@interface UIViewController : NSObject
- (id)view;
- (id)presentedViewController;
- (void)presentViewController:(id)vc animated:(BOOL)a completion:(id)c;
@end
@interface UIWindow : UIView
- (id)rootViewController;
@end
@interface UIApplication : NSObject
+ (id)sharedApplication;
- (id)keyWindow;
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
void CFPreferencesSetAppValue(CFStringRef key, CFTypeRef value, CFStringRef appID);
unsigned char CFPreferencesAppSynchronize(CFStringRef appID);
void CFRelease(CFTypeRef cf);
const void *CFNotificationCenterGetDarwinNotifyCenter(void);
typedef void (*CFNotificationCallback)(const void *center, void *observer, CFStringRef name, const void *object, const void *userInfo);
void CFNotificationCenterAddObserver(const void *center, void *observer, CFNotificationCallback callback, CFStringRef name, const void *object, NSInteger suspensionBehavior);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZBStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }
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

// ---- preferences (domain com.ztr.zbattery) ----
static BOOL pEnabled = YES, pCards = YES, pRing = YES, pGraph = YES;
static BOOL pInsights = YES, pLowPowerBtn = YES;
static BOOL pAlert20 = YES, pAlert10 = YES, pAlertFull = YES;
static long pAccent = 0;              // 0 auto, 1 green, 2 blue, 3 gold, 4 pink
static double pHistoryHours = 24;
static CFTypeRef ZBPref(const char *key) {
    CFStringRef d = ZBStr("com.ztr.zbattery"), k = ZBStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d); return v;
}
static BOOL ZBBool(const char *key, BOOL def) {
    CFTypeRef v = ZBPref(key); if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZBNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZBPref(key); if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return r < lo ? lo : (r > hi ? hi : r);
}
static void ZBLoadPrefs(void) {
    pEnabled = ZBBool("enabled", YES);
    pCards = ZBBool("showCards", YES);
    pRing = ZBBool("showRing", YES);
    pGraph = ZBBool("showGraph", YES);
    pInsights = ZBBool("showInsights", YES);
    pLowPowerBtn = ZBBool("lowPowerButton", YES);
    pAlert20 = ZBBool("alert20", YES);
    pAlert10 = ZBBool("alert10", YES);
    pAlertFull = ZBBool("alertFull", YES);
    pAccent = (long)ZBNum("accent", 0, 0, 4);
    pHistoryHours = ZBNum("historyHours", 24, 6, 72);
}
static void ZBPrefsChanged(const void *c, void *o, CFStringRef n, const void *obj, const void *info) {
    (void)c; (void)o; (void)n; (void)obj; (void)info;
    ZBLoadPrefs();
}

// ---- battery state ----
static int ZBPct(void) { // -1 unknown
    @try {
        UIDevice *d = [UIDevice currentDevice];
        [d setBatteryMonitoringEnabled:YES];
        CGFloat l = [d batteryLevel];
        if (l < 0) return -1;
        int p = (int)(l * 100.0 + 0.5);
        return p > 100 ? 100 : p;
    } @catch (id e) { return -1; }
}
static long ZBState(void) { // 0 unknown 1 unplugged 2 charging 3 full
    @try { return (long)[[UIDevice currentDevice] batteryState]; }
    @catch (id e) { return 0; }
}
static BOOL ZBLowPowerOn(void) {
    @try {
        Class pi = objc_getClass("NSProcessInfo");
        id info = pi ? RMsg((id)pi, "processInfo") : nil;
        if (info && [info respondsToSelector:sel_registerName("isLowPowerModeEnabled")])
            return ((BOOL (*)(id, SEL))objc_msgSend)(info, sel_registerName("isLowPowerModeEnabled"));
    } @catch (id e) {}
    return NO;
}
static void ZBSetLowPower(BOOL on) {
    @try {
        Class saver = objc_getClass("CDBatterySaver");
        id sv = saver ? RMsg((id)saver, "sharedInstance") : nil;
        if (sv && [sv respondsToSelector:sel_registerName("setPowerMode:")])
            ((void (*)(id, SEL, long))objc_msgSend)(sv, sel_registerName("setPowerMode:"), on ? 1 : 0);
    } @catch (id e) {}
}

// ---- history samples "ts:pct:state;..." in prefs ----
#define ZB_MAX_SAMPLES 512
static long zbTs[ZB_MAX_SAMPLES];
static int zbPct[ZB_MAX_SAMPLES];
static int zbSt[ZB_MAX_SAMPLES];
static int zbCount = 0;
static BOOL zbHistoryLoaded = NO;
static void ZBLoadHistory(void) {
    if (zbHistoryLoaded) return;
    zbHistoryLoaded = YES;
    @try {
        CFTypeRef v = ZBPref("history");
        if (!v) return;
        const char *s = [(__bridge NSString *)v UTF8String];
        if (s) {
            const char *p = s;
            while (*p && zbCount < ZB_MAX_SAMPLES) {
                char *end = 0;
                long ts = strtol(p, &end, 10); if (end == p) break;
                p = end; if (*p == ':') p++;
                long pc = strtol(p, &end, 10); if (end == p) break;
                p = end; if (*p == ':') p++;
                long st = strtol(p, &end, 10); if (end == p) break;
                p = end; if (*p == ';') p++;
                zbTs[zbCount] = ts; zbPct[zbCount] = (int)pc; zbSt[zbCount] = (int)st;
                zbCount++;
            }
        }
        CFRelease(v);
    } @catch (id e) {}
}
static void ZBSaveHistory(void) {
    @try {
        static char buf[ZB_MAX_SAMPLES * 24];
        int off = 0;
        for (int i = 0; i < zbCount; i++)
            off += snprintf(buf + off, sizeof(buf) - off, "%ld:%d:%d;", zbTs[i], zbPct[i], zbSt[i]);
        CFStringRef d = ZBStr("com.ztr.zbattery"), k = ZBStr("history");
        NSString *s = [NSString stringWithUTF8String:buf];
        CFPreferencesSetAppValue(k, (__bridge CFTypeRef)s, d);
        CFPreferencesAppSynchronize(d);
        CFRelease(k); CFRelease(d);
    } @catch (id e) {}
}
static void ZBSample(BOOL force) {
    ZBLoadHistory();
    int pct = ZBPct(); if (pct < 0) return;
    long now = time(0); long st = ZBState();
    if (!force && zbCount > 0) {
        long dt = now - zbTs[zbCount - 1];
        if (dt < 240 && zbPct[zbCount - 1] == pct) return;
        if (dt < 60) return;
    }
    if (zbCount >= ZB_MAX_SAMPLES) { // drop oldest half
        int keep = ZB_MAX_SAMPLES / 2;
        for (int i = 0; i < keep; i++) {
            zbTs[i] = zbTs[zbCount - keep + i];
            zbPct[i] = zbPct[zbCount - keep + i];
            zbSt[i] = zbSt[zbCount - keep + i];
        }
        zbCount = keep;
    }
    zbTs[zbCount] = now; zbPct[zbCount] = pct; zbSt[zbCount] = (int)st; zbCount++;
    ZBSaveHistory();
}
// measured %/min in current direction, 0 if not enough data
static double ZBRate(BOOL charging) {
    ZBLoadHistory();
    if (zbCount < 2) return 0;
    long now = time(0); int pct = ZBPct(); if (pct < 0) return 0;
    for (int i = zbCount - 1; i >= 0; i--) {
        long dt = now - zbTs[i];
        if (dt < 600) continue;              // need >=10 min span
        if (dt > 6 * 3600) break;
        double dp = charging ? (pct - zbPct[i]) : (zbPct[i] - pct);
        if (dp <= 0) return 0;
        return dp / (dt / 60.0);
    }
    return 0;
}
static void ZBFormatMinutes(double mins, char *out, unsigned long n) {
    if (mins < 1) { snprintf(out, n, "under 1 min"); return; }
    long m = (long)(mins + 0.5);
    if (m < 60) snprintf(out, n, "~%ld min", m);
    else snprintf(out, n, "~%ldh %02ldm", m / 60, m % 60);
}

// ---- colors / labels ----
static UIColor *ZBC(double r, double g, double b, double a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static UIColor *ZBAccent(int pct, long state) {
    if (pAccent == 1) return ZBC(0.19, 0.82, 0.35, 1);
    if (pAccent == 2) return ZBC(0.04, 0.52, 1.0, 1);
    if (pAccent == 3) return ZBC(1.0, 0.80, 0.0, 1);
    if (pAccent == 4) return ZBC(1.0, 0.25, 0.55, 1);
    if (ZBLowPowerOn()) return ZBC(1.0, 0.80, 0.0, 1);
    if (state == 2 || state == 3) return ZBC(0.19, 0.82, 0.35, 1);
    if (pct >= 0 && pct <= 10) return ZBC(1.0, 0.23, 0.19, 1);
    if (pct >= 0 && pct <= 20) return ZBC(1.0, 0.80, 0.0, 1);
    return ZBC(0.19, 0.82, 0.35, 1);
}
static UILabel *ZBLabel(UIView *parent, CGRect f, double size, double weight,
                        UIColor *color, NSInteger align, NSInteger tag) {
    UILabel *l = [[UILabel alloc] initWithFrame:f];
    [l setFont:[UIFont systemFontOfSize:size weight:weight]];
    [l setTextColor:color];
    [l setTextAlignment:align];
    [l setNumberOfLines:1];
    [l setTag:tag];
    [parent addSubview:l];
    return l;
}
static UIView *ZBFindTag(UIView *v, NSInteger tag) {
    if (!v) return nil;
    if ([v tag] == tag) return v;
    id subs = [v subviews];
    if (subs && [subs respondsToSelector:sel_registerName("count")]) {
        NSUInteger n = ((NSUInteger (*)(id, SEL))objc_msgSend)(subs, sel_registerName("count"));
        for (NSUInteger i = 0; i < n; i++) {
            id s = ((id (*)(id, SEL, NSUInteger))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), i);
            UIView *r = ZBFindTag(s, tag);
            if (r) return r;
        }
    }
    return nil;
}
static UIView *ZBFindScroll(UIView *v, int depth) {
    if (!v || depth > 4) return nil;
    const char *cn = object_getClassName(v);
    if (cn && (strstr(cn, "TableView") || strstr(cn, "ScrollView"))) return v;
    id subs = [v subviews];
    if (subs && [subs respondsToSelector:sel_registerName("count")]) {
        NSUInteger n = ((NSUInteger (*)(id, SEL))objc_msgSend)(subs, sel_registerName("count"));
        for (NSUInteger i = 0; i < n; i++) {
            id s = ((id (*)(id, SEL, NSUInteger))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), i);
            UIView *r = ZBFindScroll(s, depth + 1);
            if (r) return r;
        }
    }
    return nil;
}

// ---- handler (Low Power button + timer) ----
#define ZB_TAG_CARD 0x7B1701
static UIView *zbCard = nil;
static void ZBUpdateCard(void);
@interface ZBatteryHandler : NSObject
- (void)zbToggleLowPower:(id)sender;
- (void)zbTick:(id)timer;
@end
@implementation ZBatteryHandler
- (void)zbToggleLowPower:(id)sender {
    (void)sender;
    @try { ZBSetLowPower(!ZBLowPowerOn()); ZBUpdateCard(); } @catch (id e) {}
}
- (void)zbTick:(id)timer {
    (void)timer;
    @try { ZBSample(NO); ZBUpdateCard(); } @catch (id e) {}
}
@end
static ZBatteryHandler *zbHandler = nil;

// ---- alerts (Settings-open only, honest) ----
static int zbPrevPct = -1;
static void ZBAlert(const char *title, const char *msg) {
    @try {
        Class ac = objc_getClass("UIAlertController");
        Class aa = objc_getClass("UIAlertAction");
        if (!ac || !aa) return;
        id alert = ((id (*)(id, SEL, id, id, long))objc_msgSend)((id)ac,
            sel_registerName("alertControllerWithTitle:message:preferredStyle:"),
            [NSString stringWithUTF8String:title],
            [NSString stringWithUTF8String:msg], 1);
        id ok = ((id (*)(id, SEL, id, long, id))objc_msgSend)((id)aa,
            sel_registerName("actionWithTitle:style:handler:"),
            [NSString stringWithUTF8String:"OK"], 0, nil);
        if (alert && ok) RMsgId(alert, "addAction:", ok);
        id win = RMsg([UIApplication sharedApplication], "keyWindow");
        id vc = win ? RMsg(win, "rootViewController") : nil;
        while (vc && RMsg(vc, "presentedViewController")) vc = RMsg(vc, "presentedViewController");
        if (vc && alert)
            ((void (*)(id, SEL, id, BOOL, id))objc_msgSend)(vc,
                sel_registerName("presentViewController:animated:completion:"), alert, YES, nil);
    } @catch (id e) {}
}
static void ZBCheckAlerts(void) {
    if (!pEnabled) return;
    int pct = ZBPct(); long st = ZBState();
    if (pct < 0) return;
    if (zbPrevPct >= 0) {
        if (pAlert20 && zbPrevPct > 20 && pct <= 20 && st == 1)
            ZBAlert("Battery 20%", "ZBattery: battery is at 20%. Low Power Mode can help.");
        if (pAlert10 && zbPrevPct > 10 && pct <= 10 && st == 1)
            ZBAlert("Battery 10%", "ZBattery: battery is at 10%. Plug in soon bro.");
        if (pAlertFull && zbPrevPct < 100 && pct >= 100 && (st == 2 || st == 3))
            ZBAlert("Fully Charged", "ZBattery: battery is at 100%.");
    }
    zbPrevPct = pct;
}

// ---- iOS 18-style card in original Battery pane ----
static void ZBBuildCard(UIView *host) {
    CGRect hb = [host frame];
    CGFloat w = hb.size.width - 32;
    if (w < 200) w = 200;
    CGFloat h = 304;
    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(16, 104, w, h)];
    [card setTag:ZB_TAG_CARD];
    [card setBackgroundColor:ZBC(0.11, 0.11, 0.12, 0.96)];
    [[card layer] setCornerRadius:24];
    [[card layer] setBorderWidth:0.5];
    [[card layer] setBorderColor:[ZBC(1, 1, 1, 0.14) CGColor]];
    [[card layer] setShadowColor:[ZBC(0, 0, 0, 1) CGColor]];
    [[card layer] setShadowOpacity:0.35];
    [[card layer] setShadowRadius:16];
    [[card layer] setShadowOffset:CGSizeMake(0, 6)];
    [host addSubview:card];
    zbCard = card;

    ZBLabel(card, CGRectMake(18, 14, w - 36, 20), 13, 0.3, ZBC(0.65, 0.65, 0.7, 1), 0, 1); // header
    // ring layers (tag via container view 2)
    UIView *ringBox = [[UIView alloc] initWithFrame:CGRectMake(18, 42, 96, 96)];
    [ringBox setTag:2]; [ringBox setUserInteractionEnabled:NO];
    [card addSubview:ringBox];
    ZBLabel(card, CGRectMake(18, 74, 96, 34), 28, 0.7, [UIColor whiteColor], 1, 3);      // %
    ZBLabel(card, CGRectMake(126, 48, w - 144, 22), 17, 0.6, [UIColor whiteColor], 0, 4); // state
    ZBLabel(card, CGRectMake(126, 72, w - 144, 20), 14, 0.0, ZBC(0.75, 0.75, 0.8, 1), 0, 5); // estimate
    ZBLabel(card, CGRectMake(126, 94, w - 144, 20), 14, 0.0, ZBC(0.75, 0.75, 0.8, 1), 0, 6); // insight
    ZBLabel(card, CGRectMake(18, 146, w - 36, 18), 12, 0.3, ZBC(0.65, 0.65, 0.7, 1), 0, 7); // graph title
    UIView *graph = [[UIView alloc] initWithFrame:CGRectMake(18, 168, w - 36, 72)];
    [graph setTag:8]; [graph setUserInteractionEnabled:NO];
    [card addSubview:graph];
    // Low Power button (real UIButton via runtime class)
    Class btnCls = objc_getClass("UIButton");
    if (btnCls && zbHandler) {
        id btn = ((id (*)(id, SEL, long))objc_msgSend)((id)btnCls,
            sel_registerName("buttonWithType:"), 1);
        if (btn) {
            [btn setFrame:CGRectMake(18, 252, w - 36, 38)];
            [btn setTag:9];
            [btn setBackgroundColor:ZBC(1.0, 0.80, 0.0, 0.18)];
            [[btn layer] setCornerRadius:14];
            id titleLbl = RMsg(btn, "titleLabel");
            if (titleLbl) RMsgId(titleLbl, "setFont:", [UIFont systemFontOfSize:15 weight:0.6]);
            ((void (*)(id, SEL, id, long))objc_msgSend)(btn,
                sel_registerName("setTitleColor:forState:"), ZBC(1.0, 0.85, 0.2, 1), 0);
            ((void (*)(id, SEL, id, SEL, long))objc_msgSend)(btn,
                sel_registerName("addTarget:action:forControlEvents:"),
                zbHandler, sel_registerName("zbToggleLowPower:"), 1 << 6);
            [card addSubview:btn];
        }
    }
}
static void ZBUpdateCard(void) {
    if (!zbCard) return;
    @try {
        if (!pEnabled || !pCards) { [zbCard setHidden:YES]; return; }
        [zbCard setHidden:NO];
        int pct = ZBPct(); long st = ZBState();
        UIColor *accent = ZBAccent(pct, st);
        CGFloat w = [zbCard frame].size.width;
        UILabel *l;
        l = (UILabel *)ZBFindTag(zbCard, 1);
        if (l) [l setText:[NSString stringWithUTF8String:"ZBATTERY PRO  ·  iOS 18 STYLE"]];
        l = (UILabel *)ZBFindTag(zbCard, 3);
        if (l) [l setText:pct >= 0
            ? [NSString stringWithFormat:[NSString stringWithUTF8String:"%d%%"], pct]
            : [NSString stringWithUTF8String:"--%"]];
        l = (UILabel *)ZBFindTag(zbCard, 4);
        if (l) [l setText:[NSString stringWithUTF8String:
            st == 3 ? "Fully Charged" : st == 2 ? "Charging" :
            st == 1 ? (ZBLowPowerOn() ? "Low Power Mode" : "On Battery") : "Battery"]];
        char est[64] = "", ins[96] = "";
        if (st == 2 && pct >= 0 && pct < 100) {
            double rate = ZBRate(YES);
            double mins = (100 - pct) / (rate > 0.05 ? rate : 0.9);
            char t[32]; ZBFormatMinutes(mins, t, sizeof(t));
            snprintf(est, sizeof(est), "Full in %s%s", t, rate > 0.05 ? " (measured)" : "");
        } else if (st == 1 && pct >= 0) {
            double rate = ZBRate(NO);
            double mins = pct / (rate > 0.02 ? rate : 0.25);
            char t[32]; ZBFormatMinutes(mins, t, sizeof(t));
            snprintf(est, sizeof(est), "%s left%s", t, rate > 0.02 ? " (measured)" : " (estimate)");
        } else if (st == 3) snprintf(est, sizeof(est), "100%% - unplug anytime");
        l = (UILabel *)ZBFindTag(zbCard, 5);
        if (l) [l setText:[NSString stringWithUTF8String:est]];
        if (pInsights) {
            if (pct >= 0 && pct <= 10 && st == 1) snprintf(ins, sizeof(ins), "Very low - plug in now");
            else if (pct >= 0 && pct <= 20 && st == 1) snprintf(ins, sizeof(ins), "Low - Low Power Mode helps");
            else if (st == 2) snprintf(ins, sizeof(ins), "Charging - graph fills green");
            else snprintf(ins, sizeof(ins), "History builds while Settings is open");
        }
        l = (UILabel *)ZBFindTag(zbCard, 6);
        if (l) { [l setText:[NSString stringWithUTF8String:ins]]; [l setHidden:!pInsights]; }
        // ring
        UIView *ringBox = ZBFindTag(zbCard, 2);
        if (ringBox) {
            [ringBox setHidden:!pRing];
            id subs = [[ringBox layer] respondsToSelector:sel_registerName("sublayers")]
                ? RMsg([ringBox layer], "sublayers") : nil;
            if (subs && [subs respondsToSelector:sel_registerName("count")]) {
                // remove old layers via copy of count (layers remove themselves)
                NSUInteger n = ((NSUInteger (*)(id, SEL))objc_msgSend)(subs, sel_registerName("count"));
                for (NSUInteger i = 0; i < n; i++) {
                    id layer = ((id (*)(id, SEL, NSUInteger))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), 0);
                    if (layer) RMsg(layer, "removeFromSuperlayer");
                }
            }
            if (pRing) {
                for (int i = 0; i < 2; i++) {
                    CAShapeLayer *ring = [CAShapeLayer layer];
                    [ring setFrame:CGRectMake(0, 0, 96, 96)];
                    UIBezierPath *path = [UIBezierPath bezierPath];
                    [path addArcWithCenter:CGPointMake(48, 48) radius:42
                                startAngle:-1.5708 endAngle:4.7124 clockwise:YES];
                    [ring setPath:[path CGPath]];
                    [ring setFillColor:[ZBC(0, 0, 0, 0) CGColor]];
                    [ring setStrokeColor:[(i == 0 ? ZBC(1, 1, 1, 0.15) : accent) CGColor]];
                    [ring setLineWidth:10];
                    [ring setLineCap:[NSString stringWithUTF8String:"round"]];
                    [ring setStrokeEnd:i == 0 ? 1.0 : (pct >= 0 ? pct / 100.0 : 0)];
                    [[ringBox layer] addSublayer:ring];
                }
            }
        }
        // graph bars (last pHistoryHours, up to 48 bars)
        l = (UILabel *)ZBFindTag(zbCard, 7);
        if (l) {
            char gt[48];
            snprintf(gt, sizeof(gt), "LAST %d HOURS", (int)pHistoryHours);
            [l setText:[NSString stringWithUTF8String:gt]];
            [l setHidden:!pGraph];
        }
        UIView *graph = ZBFindTag(zbCard, 8);
        if (graph) {
            [graph setHidden:!pGraph];
            id subs = [graph subviews];
            if (subs && [subs respondsToSelector:sel_registerName("count")]) {
                NSUInteger n = ((NSUInteger (*)(id, SEL))objc_msgSend)(subs, sel_registerName("count"));
                for (NSUInteger i = 0; i < n; i++) {
                    id s = ((id (*)(id, SEL, NSUInteger))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), 0);
                    if (s) [s removeFromSuperview];
                }
            }
            if (pGraph) {
                ZBLoadHistory();
                long cutoff = time(0) - (long)(pHistoryHours * 3600);
                int idx[ZB_MAX_SAMPLES]; int m = 0;
                for (int i = 0; i < zbCount; i++) if (zbTs[i] >= cutoff) idx[m++] = i;
                CGFloat gw = w - 36, gh = 72;
                if (m == 0) {
                    ZBLabel(graph, CGRectMake(0, 26, gw, 20), 13, 0.0,
                            ZBC(0.6, 0.6, 0.65, 1), 1, 0);
                    UILabel *gl = (UILabel *)([[graph subviews] respondsToSelector:sel_registerName("lastObject")]
                        ? RMsg([graph subviews], "lastObject") : nil);
                    if (gl) [gl setText:[NSString stringWithUTF8String:"Collecting battery history..."]];
                } else {
                    int bars = m < 48 ? m : 48;
                    CGFloat bw = gw / bars;
                    for (int b = 0; b < bars; b++) {
                        int i = idx[(b * m) / bars];
                        CGFloat bh = 4 + (gh - 8) * (zbPct[i] / 100.0);
                        UIView *bar = [[UIView alloc] initWithFrame:
                            CGRectMake(b * bw + 1, gh - bh, bw - 2 > 2 ? bw - 2 : 2, bh)];
                        [bar setBackgroundColor:(zbSt[i] == 2 || zbSt[i] == 3)
                            ? ZBC(0.19, 0.82, 0.35, 0.95) : accent];
                        [[bar layer] setCornerRadius:2];
                        [graph addSubview:bar];
                    }
                }
            }
        }
        // Low Power button title/visibility
        UIView *btn = ZBFindTag(zbCard, 9);
        if (btn) {
            [btn setHidden:!pLowPowerBtn];
            ((void (*)(id, SEL, id, long))objc_msgSend)(btn,
                sel_registerName("setTitle:forState:"),
                [NSString stringWithUTF8String:ZBLowPowerOn()
                    ? "Low Power Mode: ON  (tap to turn off)"
                    : "Low Power Mode: OFF  (tap to turn on)"], 0);
        }
    } @catch (id e) {}
}

// ---- inject into original Battery pane ----
@interface UIViewController (ZBattery)
- (void)zb_viewWillAppear:(BOOL)animated;
@end
@implementation UIViewController (ZBattery)
- (void)zb_viewWillAppear:(BOOL)animated {
    [self zb_viewWillAppear:animated]; // original after exchange
    @try {
        if (!pEnabled || !pCards) return;
        const char *cn = object_getClassName(self);
        if (!cn || !strstr(cn, "Battery")) return;
        UIView *host = [self view];
        if (!host) return;
        ZBSample(YES);
        UIView *existing = ZBFindTag(host, ZB_TAG_CARD);
        if (!existing) {
            ZBBuildCard(host);
            UIView *scroll = ZBFindScroll(host, 0);
            if (scroll && [scroll respondsToSelector:sel_registerName("setContentInset:")]) {
                typedef struct { CGFloat top, left, bottom, right; } ZBInsets;
                ZBInsets cur = ((ZBInsets (*)(id, SEL))objc_msgSend)(scroll, sel_registerName("contentInset"));
                if (cur.top < 320) {
                    cur.top += 320;
                    ((void (*)(id, SEL, ZBInsets))objc_msgSend)(scroll, sel_registerName("setContentInset:"), cur);
                    CGPoint off = ((CGPoint (*)(id, SEL))objc_msgSend)(scroll, sel_registerName("contentOffset"));
                    off.y = -cur.top;
                    ((void (*)(id, SEL, CGPoint))objc_msgSend)(scroll, sel_registerName("setContentOffset:"), off);
                }
            }
        } else {
            zbCard = existing;
            [host bringSubviewToFront:existing];
        }
        ZBUpdateCard();
        ZBCheckAlerts();
    } @catch (id e) {}
}
@end

__attribute__((constructor)) static void ZBatteryInit(void) {
    @try {
        // Settings app only, even if the filter ever changes.
        NSString *bid = [[NSBundle mainBundle] bundleIdentifier];
        if (!bid || ![bid isEqualToString:[NSString stringWithUTF8String:"com.apple.Preferences"]]) return;
        ZBLoadPrefs();
        CFStringRef n = ZBStr("com.ztr.zbattery/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZBPrefsChanged, n, 0, 4);
        CFRelease(n);
        zbHandler = [[ZBatteryHandler alloc] init];
        Class vc = objc_getClass("UIViewController");
        if (vc) {
            Method m1 = class_getInstanceMethod(vc, sel_registerName("viewWillAppear:"));
            Method m2 = class_getInstanceMethod(vc, sel_registerName("zb_viewWillAppear:"));
            if (m1 && m2) method_exchangeImplementations(m1, m2);
        }
        // Sample + alerts every 60s while Settings is open (no window).
        [NSTimer scheduledTimerWithTimeInterval:60 target:zbHandler
                                       selector:sel_registerName("zbTick:")
                                       userInfo:nil repeats:YES];
        ZBSample(YES);
        zbPrevPct = ZBPct();
    } @catch (id e) {}
}
