void *memcpy(void *, const void *, unsigned long);
// ZCallRecord 1.0.0 — call notes + microphone voice recorder by taym (ZTR)
// HONEST: iOS blocks recording the other caller. This records YOUR
// microphone / your voice only. Get consent before recording anyone.
// Panel: record/stop, timer, notes field, recordings list, tap to play.
// AVFoundation loaded at runtime, fully guarded; if unavailable the
// panel shows an error instead of crashing. SpringBoard only, panel
// window touchable only while open, no launch hook, 6s delay.
// Plain Objective-C, no Logos, no blocks.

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
int strcmp(const char *, const char *);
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
void CFNotificationCenterAddObserver(const void *center, const void *observer, CFNotificationCallback callback, CFStringRef name, const void *object, NSInteger suspensionBehavior);
extern void *_dispatch_main_q;
typedef void (*dispatch_function_t)(void *);
long long dispatch_time(long long when, long long delta);
void dispatch_after_f(long long when, void *queue, void *context, dispatch_function_t work);
void dispatch_async_f(void *queue, void *context, dispatch_function_t work);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZCRStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// runtime helpers (classes not in stubs: UIButton, UIScrollView, UIPasteboard…)
static id RMsg(id o, const char *s) {
    if (!o) return nil;
    SEL q = sel_registerName(s);
    if (![o respondsToSelector:q]) return nil;
    return objc_msgSend(o, q);
}
static id RMsgId(id o, const char *s, id a) {
    if (!o) return nil;
    SEL q = sel_registerName(s);
    if (![o respondsToSelector:q]) return nil;
    return objc_msgSend(o, q, a);
}
static id RNew(const char *cls) {
    Class c = objc_getClass(cls);
    if (!c) return nil;
    return objc_msgSend(objc_msgSend((id)c, sel_registerName("alloc")), sel_registerName("init"));
}
static id RNewFrame(const char *cls, CGRect f) {
    Class c = objc_getClass(cls);
    if (!c) return nil;
    id o = objc_msgSend((id)c, sel_registerName("alloc"));
    SEL q = sel_registerName("initWithFrame:");
    if (![o respondsToSelector:q]) return nil;
    return ((id (*)(id, SEL, CGRect))objc_msgSend)(o, q, f);
}

// ---- preferences ----
static BOOL pEnabled = YES, pFloating = YES, pOpenPanel = NO;
static long pPanelColor = 0;
static double ZCRClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZCRPref(const char *key) {
    CFStringRef d = ZCRStr("com.ztr.zcallrecord"), k = ZCRStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d); return v;
}
static BOOL ZCRPrefBool(const char *key, BOOL def) {
    CFTypeRef v = ZCRPref(key); if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZCRPrefNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZCRPref(key); if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZCRClamp(r, lo, hi);
}
static void ZCRLoadPrefs(void) {
    pEnabled = ZCRPrefBool("enabled", YES);
    pFloating = ZCRPrefBool("floatingButton", YES);
    pOpenPanel = ZCRPrefBool("openPanel", NO);
    pPanelColor = (long)ZCRPrefNum("panelColor", 0, 0, 4);
}

static UIWindow *gPanelWin = nil, *gFloatWin = nil;
static UIView *gPanel = nil, *gList = nil;
static UILabel *gStatus = nil, *gTimer = nil, *gRecBtnLabel = nil;
static UIView *gRecBtn = nil;
static id gNotesField = nil;
static id gHandler = nil;
static id gRecorder = nil, gPlayer = nil;
static BOOL gRecording = NO, gPanelOpen = NO;
static double gRecStart = 0;
static char gCurPath[512] = "";
static NSTimer *gTick = nil;

static id ZCRC(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static id ZCRPanelColor(void) {
    switch (pPanelColor) {
        case 1: return ZCRC(0.05,0.22,0.1,0.98);
        case 2: return ZCRC(0.05,0.12,0.3,0.98);
        case 3: return ZCRC(0.3,0.08,0.2,0.98);
        case 4: return ZCRC(0.96,0.97,0.98,0.99);
        default: return ZCRC(0.09,0.09,0.11,0.98);
    }
}
static id ZCRTextColor(void) {
    return pPanelColor == 4 ? ZCRC(0.08,0.08,0.1,1) : [UIColor whiteColor];
}
static void ZCRStatus(const char *txt) {
    if (gStatus) [gStatus setText:[NSString stringWithUTF8String:txt]];
}
static double ZCRNow(void) {
    struct timeval { long tv_sec; int tv_usec; } tv;
    extern int gettimeofday(void *, void *);
    gettimeofday(&tv, 0);
    return tv.tv_sec + tv.tv_usec / 1000000.0;
}
static const char *ZCRDir(void) {
    static char dir[256] = "";
    if (dir[0]) return dir;
    const char *cands[2] = {"/var/mobile/Library/ZCallRecord", "/tmp/ZCallRecord"};
    for (int i = 0; i < 2; i++) {
        @try {
            Class fm = objc_getClass("NSFileManager");
            id mgr = fm ? RMsg((id)fm, "defaultManager") : nil;
            if (!mgr) break;
            SEL q = sel_registerName("createDirectoryAtPath:withIntermediateDirectories:attributes:error:");
            if ([mgr respondsToSelector:q]) {
                BOOL ok = ((BOOL (*)(id, SEL, id, BOOL, id, void *))objc_msgSend)(
                    mgr, q, [NSString stringWithUTF8String:cands[i]], YES, nil, (void *)0);
                if (ok) { snprintf(dir, sizeof(dir), "%s", cands[i]); return dir; }
            }
        } @catch (id e) {}
    }
    snprintf(dir, sizeof(dir), "%s", cands[1]);
    return dir;
}
static BOOL ZCRLoadAV(void) {
    if (objc_getClass("AVAudioRecorder")) return YES;
    dlopen("/System/Library/Frameworks/AVFoundation.framework/AVFoundation", 1);
    return objc_getClass("AVAudioRecorder") != nil;
}
static void ZCRRefreshList(void);
static void ZCRStopRecording(void) {
    @try {
        if (gRecorder) RMsg(gRecorder, "stop");
        gRecorder = nil;
        gRecording = NO;
        if (gRecBtn) [gRecBtn setBackgroundColor:ZCRC(1,0.23,0.19,1)];
        if (gRecBtnLabel) [gRecBtnLabel setText:[NSString stringWithUTF8String:"● Record"]];
        // save note next to recording
        if (gCurPath[0] && gNotesField) {
            id note = RMsg(gNotesField, "text");
            if (note) {
                char np[560];
                snprintf(np, sizeof(np), "%s.txt", gCurPath);
                SEL q = sel_registerName("writeToFile:atomically:encoding:error:");
                if ([note respondsToSelector:q])
                    ((BOOL (*)(id, SEL, id, BOOL, unsigned long, void *))objc_msgSend)(
                        note, q, [NSString stringWithUTF8String:np], YES, 4, (void *)0);
            }
        }
        ZCRStatus("Saved. Tap a recording to play.");
        ZCRRefreshList();
    } @catch (id e) { ZCRStatus("Stop failed"); }
}
static void ZCRStartRecording(void) {
    @try {
        if (!ZCRLoadAV()) { ZCRStatus("Error: AVFoundation unavailable on this device"); return; }
        Class sesCls = objc_getClass("AVAudioSession");
        id session = sesCls ? RMsg((id)sesCls, "sharedInstance") : nil;
        if (session) {
            SEL q = sel_registerName("setCategory:error:");
            if ([session respondsToSelector:q])
                ((BOOL (*)(id, SEL, id, void *))objc_msgSend)(session, q,
                    [NSString stringWithUTF8String:"AVAudioSessionCategoryPlayAndRecord"], (void *)0);
            SEL q2 = sel_registerName("setActive:error:");
            if ([session respondsToSelector:q2])
                ((BOOL (*)(id, SEL, BOOL, void *))objc_msgSend)(session, q2, YES, (void *)0);
        }
        char path[512];
        snprintf(path, sizeof(path), "%s/rec-%lld.m4a", ZCRDir(), (long long)ZCRNow());
        snprintf(gCurPath, sizeof(gCurPath), "%s", path);
        Class urlCls = objc_getClass("NSURL");
        id url = urlCls ? RMsgId((id)urlCls, "fileURLWithPath:",
                                 [NSString stringWithUTF8String:path]) : nil;
        id settings = RNew("NSMutableDictionary");
        if (settings) {
            SEL set = sel_registerName("setObject:forKey:");
            ((void (*)(id, SEL, id, id))objc_msgSend)(settings, set,
                [NSNumber numberWithInt:1633772320], [NSString stringWithUTF8String:"AVFormatIDKey"]);
            Class numCls = objc_getClass("NSNumber");
            id rateNum = nil;
            SEL nd = sel_registerName("numberWithDouble:");
            if (numCls && [(id)numCls respondsToSelector:nd])
                rateNum = ((id (*)(id, SEL, double))objc_msgSend)((id)numCls, nd, 44100.0);
            if (rateNum)
                ((void (*)(id, SEL, id, id))objc_msgSend)(settings, set, rateNum,
                    [NSString stringWithUTF8String:"AVSampleRateKey"]);
            ((void (*)(id, SEL, id, id))objc_msgSend)(settings, set,
                [NSNumber numberWithInt:1], [NSString stringWithUTF8String:"AVNumberOfChannelsKey"]);
            ((void (*)(id, SEL, id, id))objc_msgSend)(settings, set,
                [NSNumber numberWithInt:96], [NSString stringWithUTF8String:"AVEncoderAudioQualityKey"]);
        }
        Class recCls = objc_getClass("AVAudioRecorder");
        id rec = recCls ? objc_msgSend((id)recCls, sel_registerName("alloc")) : nil;
        SEL init = sel_registerName("initWithURL:settings:error:");
        if (!rec || ![rec respondsToSelector:init]) {
            ZCRStatus("Error: recorder unavailable (mic blocked?)"); return;
        }
        rec = ((id (*)(id, SEL, id, id, void *))objc_msgSend)(rec, init, url, settings, (void *)0);
        if (!rec) { ZCRStatus("Error: could not start (mic permission?)"); return; }
        RMsg(rec, "prepareToRecord");
        SEL rq = sel_registerName("record");
        BOOL ok = [rec respondsToSelector:rq] &&
                  ((BOOL (*)(id, SEL))objc_msgSend)(rec, rq);
        if (!ok) { ZCRStatus("Error: record failed (mic permission?)"); return; }
        gRecorder = rec;
        gRecording = YES;
        gRecStart = ZCRNow();
        if (gRecBtn) [gRecBtn setBackgroundColor:ZCRC(0.35,0.35,0.4,1)];
        if (gRecBtnLabel) [gRecBtnLabel setText:[NSString stringWithUTF8String:"■ Stop"]];
        ZCRStatus("Recording your microphone only…");
    } @catch (id e) { ZCRStatus("Error starting recorder"); }
}
static void ZCRPlay(const char *path) {
    @try {
        if (!ZCRLoadAV()) { ZCRStatus("Error: AVFoundation unavailable"); return; }
        if (gPlayer) RMsg(gPlayer, "stop");
        Class urlCls = objc_getClass("NSURL");
        id url = urlCls ? RMsgId((id)urlCls, "fileURLWithPath:",
                                 [NSString stringWithUTF8String:path]) : nil;
        Class plCls = objc_getClass("AVAudioPlayer");
        id pl = plCls ? objc_msgSend((id)plCls, sel_registerName("alloc")) : nil;
        SEL init = sel_registerName("initWithContentsOfURL:error:");
        if (!pl || ![pl respondsToSelector:init]) { ZCRStatus("Error: player unavailable"); return; }
        pl = ((id (*)(id, SEL, id, void *))objc_msgSend)(pl, init, url, (void *)0);
        if (!pl) { ZCRStatus("Error: cannot play file"); return; }
        gPlayer = pl;
        RMsg(pl, "prepareToPlay");
        RMsg(pl, "play");
        ZCRStatus("Playing…");
    } @catch (id e) { ZCRStatus("Play failed"); }
}

@interface ZCallRecordHandler : NSObject
- (void)recTap:(id)g;
- (void)closeTap:(id)g;
- (void)floatTap:(id)g;
- (void)fileTap:(id)g;
- (void)tick:(id)t;
@end
static void ZCRShowPanel(BOOL show);
static char gFiles[10][512];
static int gFileN = 0;
@implementation ZCallRecordHandler
- (void)recTap:(id)g { if (gRecording) ZCRStopRecording(); else ZCRStartRecording(); }
- (void)closeTap:(id)g { ZCRShowPanel(NO); }
- (void)floatTap:(id)g { ZCRShowPanel(!gPanelOpen); }
- (void)fileTap:(id)g {
    @try {
        int i = (int)[[g view] tag];
        if (i >= 0 && i < gFileN) ZCRPlay(gFiles[i]);
    } @catch (id e) {}
}
- (void)tick:(id)t {
    if (!gTimer) return;
    if (gRecording) {
        int s = (int)(ZCRNow() - gRecStart);
        char buf[32];
        snprintf(buf, sizeof(buf), "● %02d:%02d", s / 60, s % 60);
        [gTimer setText:[NSString stringWithUTF8String:buf]];
        [gTimer setTextColor:ZCRC(1,0.3,0.28,1)];
    } else {
        [gTimer setText:[NSString stringWithUTF8String:"00:00"]];
        [gTimer setTextColor:ZCRTextColor()];
    }
}
@end

static void ZCRRefreshList(void) {
    if (!gList) return;
    @try {
        id subs = [gList subviews];
        if (subs) ((void (*)(id, SEL, SEL))objc_msgSend)(subs, sel_registerName("makeObjectsPerformSelector:"), sel_registerName("removeFromSuperview"));
        gFileN = 0;
        Class fm = objc_getClass("NSFileManager");
        id mgr = fm ? RMsg((id)fm, "defaultManager") : nil;
        id names = nil;
        if (mgr) {
            SEL q = sel_registerName("contentsOfDirectoryAtPath:error:");
            if ([mgr respondsToSelector:q])
                names = ((id (*)(id, SEL, id, void *))objc_msgSend)(mgr, q,
                    [NSString stringWithUTF8String:ZCRDir()], (void *)0);
        }
        long count = names ? (long)RMsg(names, "count") : 0;
        CGRect lf = [gList frame];
        double y = 0;
        for (long i = count - 1; i >= 0 && gFileN < 8; i--) {
            id name = nil;
            SEL q = sel_registerName("objectAtIndex:");
            if ([names respondsToSelector:q])
                name = ((id (*)(id, SEL, unsigned long))objc_msgSend)(names, q, (unsigned long)i);
            const char *ns = name ? [name UTF8String] : 0;
            if (!ns) continue;
            int len = (int)strlen(ns);
            if (len < 4 || strcmp(ns + len - 4, ".m4a") != 0) continue;
            snprintf(gFiles[gFileN], 512, "%s/%s", ZCRDir(), ns);
            UIView *row = [[UIView alloc] initWithFrame:CGRectMake(0, y, lf.size.width, 38)];
            [row setBackgroundColor:ZCRC(0.5,0.5,0.55,0.18)];
            [[row layer] setCornerRadius:12];
            [[row layer] setMasksToBounds:YES];
            [row setTag:gFileN];
            UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(14, 9, lf.size.width - 28, 20)];
            char buf[300];
            snprintf(buf, sizeof(buf), "▶  %s", ns);
            [l setText:[NSString stringWithUTF8String:buf]];
            [l setFont:[UIFont systemFontOfSize:13 weight:0.45]];
            [l setTextColor:ZCRTextColor()];
            [l setUserInteractionEnabled:NO];
            [row addSubview:l];
            [row addGestureRecognizer:[[UITapGestureRecognizer alloc]
                initWithTarget:gHandler action:sel_registerName("fileTap:")]];
            [gList addSubview:row];
            gFileN++;
            y += 46;
        }
        if (gFileN == 0) {
            UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(0, 6, lf.size.width, 20)];
            [l setText:[NSString stringWithUTF8String:"No recordings yet"]];
            [l setFont:[UIFont systemFontOfSize:13 weight:0.4]];
            [l setTextColor:ZCRTextColor()];
            [l setTextAlignment:1];
            [gList addSubview:l];
        }
    } @catch (id e) {}
}
static UIWindow *ZCRMakeWindow(CGRect f) {
    UIWindow *w = [[UIWindow alloc] initWithFrame:f];
    [w setWindowLevel:9999];
    [w setBackgroundColor:[UIColor clearColor]];
    UIViewController *vc = [[UIViewController alloc] init];
    [w setRootViewController:vc];
    @try {
        id kw = [[UIApplication sharedApplication] keyWindow];
        id scene = kw ? [kw windowScene] : nil;
        if (scene) [w setWindowScene:scene];
    } @catch (id e) {}
    [w setHidden:YES];
    return w;
}
static UILabel *ZCRLabel(UIView *parent, CGRect f, const char *txt, double size, double weight, NSInteger align) {
    UILabel *l = [[UILabel alloc] initWithFrame:f];
    [l setText:[NSString stringWithUTF8String:txt]];
    [l setFont:[UIFont systemFontOfSize:size weight:weight]];
    [l setTextColor:ZCRTextColor()];
    [l setTextAlignment:align];
    [l setUserInteractionEnabled:NO];
    [parent addSubview:l];
    return l;
}
static void ZCRShowPanel(BOOL show) {
    gPanelOpen = show;
    if (gPanelWin) [gPanelWin setHidden:!show];
    if (show) ZCRRefreshList();
}
static void ZCRCreate(void *unused) {
    (void)unused;
    @try {
        if (!gHandler) gHandler = [[ZCallRecordHandler alloc] init];
        CGRect b = [[UIScreen mainScreen] bounds];
        double W = b.size.width, H = b.size.height;
        if (!gPanelWin) {
            double pw = W - 24, ph = 520; if (ph > H - 110) ph = H - 110;
            gPanelWin = ZCRMakeWindow(CGRectMake(12, H - ph - 28, pw, ph));
            gPanel = [[UIView alloc] initWithFrame:CGRectMake(0, 0, pw, ph)];
            [[gPanel layer] setCornerRadius:26];
            [[gPanel layer] setMasksToBounds:YES];
            [[gPanel layer] setShadowColor:[ZCRC(0,0,0,1) CGColor]];
            [[gPanel layer] setShadowOpacity:0.35];
            [[gPanel layer] setShadowRadius:18];
            [[gPanel layer] setShadowOffset:CGSizeMake(0, 6)];
            [[[gPanelWin rootViewController] view] addSubview:gPanel];
            ZCRLabel(gPanel, CGRectMake(18, 12, pw - 70, 26), "ZCallRecord", 19, 0.7, 0);
            UILabel *warn = ZCRLabel(gPanel, CGRectMake(18, 40, pw - 36, 34),
                "Records YOUR microphone only — iOS blocks the other caller. Get consent first.", 11.5, 0.4, 0);
            [warn setNumberOfLines:2];
            UIView *close = [[UIView alloc] initWithFrame:CGRectMake(pw - 48, 10, 36, 36)];
            [close setBackgroundColor:ZCRC(0.5,0.5,0.55,0.35)];
            [[close layer] setCornerRadius:18];
            [[close layer] setMasksToBounds:YES];
            UILabel *cx = [[UILabel alloc] initWithFrame:CGRectMake(0, 3, 36, 30)];
            [cx setText:[NSString stringWithUTF8String:"×"]];
            [cx setFont:[UIFont systemFontOfSize:22 weight:0.6]];
            [cx setTextAlignment:1];
            [close addSubview:cx];
            [close addGestureRecognizer:[[UITapGestureRecognizer alloc]
                initWithTarget:gHandler action:sel_registerName("closeTap:")]];
            [gPanel addSubview:close];
            gTimer = ZCRLabel(gPanel, CGRectMake(18, 80, pw - 36, 44), "00:00", 38, 0.65, 1);
            gRecBtn = [[UIView alloc] initWithFrame:CGRectMake(pw / 2 - 90, 132, 180, 52)];
            [gRecBtn setBackgroundColor:ZCRC(1,0.23,0.19,1)];
            [[gRecBtn layer] setCornerRadius:26];
            [[gRecBtn layer] setMasksToBounds:YES];
            gRecBtnLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 13, 180, 26)];
            [gRecBtnLabel setText:[NSString stringWithUTF8String:"● Record"]];
            [gRecBtnLabel setFont:[UIFont systemFontOfSize:18 weight:0.65]];
            [gRecBtnLabel setTextColor:[UIColor whiteColor]];
            [gRecBtnLabel setTextAlignment:1];
            [gRecBtnLabel setUserInteractionEnabled:NO];
            [gRecBtn addSubview:gRecBtnLabel];
            [gRecBtn addGestureRecognizer:[[UITapGestureRecognizer alloc]
                initWithTarget:gHandler action:sel_registerName("recTap:")]];
            [gPanel addSubview:gRecBtn];
            ZCRLabel(gPanel, CGRectMake(18, 196, pw - 36, 18), "Call notes", 13, 0.6, 0);
            gNotesField = RNewFrame("UITextField", CGRectMake(18, 218, pw - 36, 42));
            if (gNotesField) {
                [gNotesField setBackgroundColor:ZCRC(0.5,0.5,0.55,0.2)];
                [[gNotesField layer] setCornerRadius:12];
                [[gNotesField layer] setMasksToBounds:YES];
                RMsgId(gNotesField, "setPlaceholder:",
                       [NSString stringWithUTF8String:"  Type notes, saved with recording"]);
                RMsgId(gNotesField, "setTextColor:", ZCRTextColor());
                [gPanel addSubview:gNotesField];
            }
            ZCRLabel(gPanel, CGRectMake(18, 272, pw - 36, 18), "Recordings (tap to play)", 13, 0.6, 0);
            gList = [[UIView alloc] initWithFrame:CGRectMake(18, 296, pw - 36, ph - 296 - 44)];
            [gPanel addSubview:gList];
            gStatus = ZCRLabel(gPanel, CGRectMake(18, ph - 38, pw - 36, 22),
                               "Saved in Library/ZCallRecord", 12, 0.45, 1);
            gTick = [NSTimer scheduledTimerWithTimeInterval:0.5 target:gHandler
                        selector:sel_registerName("tick:") userInfo:nil repeats:YES];
        }
        [gPanel setBackgroundColor:ZCRPanelColor()];
        ZCRRefreshList();
        if (!gFloatWin) {
            gFloatWin = ZCRMakeWindow(CGRectMake(14, H * 0.62, 54, 54));
            UIView *btn = [[UIView alloc] initWithFrame:CGRectMake(1, 1, 52, 52)];
            [btn setBackgroundColor:ZCRC(1,0.23,0.19,0.96)];
            [[btn layer] setCornerRadius:26];
            [[btn layer] setMasksToBounds:YES];
            [[btn layer] setShadowColor:[ZCRC(0,0,0,1) CGColor]];
            [[btn layer] setShadowOpacity:0.3];
            [[btn layer] setShadowRadius:10];
            [[btn layer] setShadowOffset:CGSizeMake(0, 4)];
            UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(0, 12, 52, 28)];
            [l setText:[NSString stringWithUTF8String:"●"]];
            [l setFont:[UIFont systemFontOfSize:24 weight:0.7]];
            [l setTextColor:[UIColor whiteColor]];
            [l setTextAlignment:1];
            [l setUserInteractionEnabled:NO];
            [btn addSubview:l];
            [btn addGestureRecognizer:[[UITapGestureRecognizer alloc]
                initWithTarget:gHandler action:sel_registerName("floatTap:")]];
            [[[gFloatWin rootViewController] view] addSubview:btn];
        }
        [gFloatWin setHidden:!(pEnabled && pFloating)];
        if (!pEnabled) ZCRShowPanel(NO);
        else if (pOpenPanel) ZCRShowPanel(YES);
    } @catch (id e) {}
}
static void ZCRPrefsChanged(const void *center, void *observer, CFStringRef name,
                            const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    ZCRLoadPrefs();
    dispatch_async_f(&_dispatch_main_q, 0, ZCRCreate);
}
__attribute__((constructor))
static void ZCallRecordInit(void) {
    ZCRLoadPrefs();
    CFStringRef name = ZCRStr("com.ztr.zcallrecord/prefsChanged");
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                    0, ZCRPrefsChanged, name, 0, 4);
    CFRelease(name);
    dispatch_after_f(dispatch_time(0, 6000LL * 1000000LL), &_dispatch_main_q, 0, ZCRCreate);
}
