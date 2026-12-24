void *memcpy(void *, const void *, unsigned long);
// ZEmoji Noto 2.0.0 — original drawn ZTR emoji panel by taym (ZTR)
// 40 emoji faces drawn by us with CAShapeLayer/UIBezierPath (vector,
// green ZTR accent). Tap a face = copies its unicode emoji so it shows
// in any chat; long-press = copies the drawn face as an image.
// Categories + Recent. NOT a system emoji-font replacement (honest
// limit): other apps still render unicode with Apple's emoji font.
// SpringBoard only. 1.1: lazy startup (no window at launch, floating
// button default off, panel only from Settings). Panel touchable while open, floating
// button optional, crash-guarded, no launch hook, 6s delayed creation.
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
static CFStringRef ZEStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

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
static BOOL pEnabled = YES, pFloating = NO, pCopyImageTap = NO;
static long pPanelColor = 0;
static long pFaceStyle = 1; // 0 ZTR glossy 1 Noto-style flat      // 0 Dark 1 Green 2 Blue 3 Pink 4 White
static double pPanelSize = 1.0;   // 0.8..1.15
static double ZEClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static CFTypeRef ZEPref(const char *key) {
    CFStringRef d = ZEStr("com.ztr.zemoji"), k = ZEStr(key);
    CFTypeRef v = CFPreferencesCopyAppValue(k, d);
    CFRelease(k); CFRelease(d); return v;
}
static BOOL ZEPrefBool(const char *key, BOOL def) {
    CFTypeRef v = ZEPref(key); if (!v) return def;
    BOOL r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); return r;
}
static double ZEPrefNum(const char *key, double def, double lo, double hi) {
    CFTypeRef v = ZEPref(key); if (!v) return def;
    double r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v);
    return ZEClamp(r, lo, hi);
}
static BOOL pOpenPanel = NO;
static void ZELoadPrefs(void) {
    pEnabled = ZEPrefBool("enabled", YES);
    pFloating = ZEPrefBool("floatingButton", NO);
    pCopyImageTap = ZEPrefBool("copyImageOnTap", NO);
    pOpenPanel = ZEPrefBool("openPanel", NO);
    pPanelColor = (long)ZEPrefNum("panelColor", 0, 0, 4);
    pFaceStyle = (long)ZEPrefNum("faceStyle", 1, 0, 1);
    pPanelSize = ZEPrefNum("panelSize", 1.0, 0.8, 1.15);
}

// ---- emoji table: unicode, category, face, eyes, mouth, extra ----
// cat 0 Faces 1 Love 2 Cool 3 ZTR ; face 0 yellow 1 green 2 pink 3 blue 4 red 5 white
// eyes 0 dots 1 happy 2 hearts 3 stars 4 X 5 wink 6 closed 7 raised
// mouth 0 smile 1 grin 2 laugh 3 flat 4 frown 5 o 6 tongue 7 smirk 8 kiss
// extra 0 none 1 blush 2 tear 3 sweat 4 shades 5 Z 6 heart 7 anger 8 zzz
typedef struct { const char *uni; const char *name; int cat, face, eyes, mouth, extra; } ZEEmoji;
static const ZEEmoji kEmoji[40] = {
    {"😀","Grin",0,0,0,1,0},{"😄","Happy",0,0,1,2,0},{"😂","Laugh cry",0,0,1,2,2},
    {"🤣","Rolling",0,0,4,2,2},{"😊","Blush",0,0,1,0,1},{"😉","Wink",0,0,5,0,0},
    {"😴","Sleep",0,0,6,5,8},{"😢","Cry",0,0,0,4,2},{"😭","Sob",0,0,6,4,2},
    {"😡","Angry",0,4,7,4,7},{"🤯","Mind blown",0,0,3,5,0},{"🥳","Party",0,0,1,2,6},
    {"😍","Heart eyes",1,0,2,0,6},{"🥰","In love",1,2,1,0,1},{"😘","Kiss",1,0,5,8,6},
    {"💚","Green heart",1,1,2,0,6},{"❤️","Heart",1,4,2,0,6},{"🫶","Heart hands",1,2,2,1,6},
    {"😎","Cool",2,0,0,7,4},{"🤩","Star struck",2,0,3,1,0},{"🔥","Fire",2,4,3,7,0},
    {"💯","100",2,5,3,7,5},{"👑","King",2,0,0,7,3},{"🚀","Rocket",2,3,3,1,0},
    {"⚡","Bolt",2,0,3,7,5},{"🎮","Gamer",2,3,0,1,4},{"🏆","Trophy",2,0,3,2,0},
    {"💎","Gem",2,3,3,0,0},
    {"Z","ZTR Z",3,1,0,0,5},{"💚","Zeo love",3,1,2,0,5},{"😎","ZTR cool",3,1,0,7,4},
    {"🤖","Zeo bot",3,5,3,3,5},{"👾","ZTR alien",3,1,3,1,0},{"🛸","ZTR UFO",3,3,0,5,5},
    {"🌍","ZTR World",3,3,1,0,5},{"⌚","ZTR Watch",3,5,0,0,5},{"📱","ZTR Phone",3,5,0,1,5},
    {"🎧","ZTR Music",3,1,6,0,5},{"⚽","ZTR Ball",3,5,0,1,0},{"🏁","ZTR Win",3,1,3,2,5},
};
#define ZE_COUNT 40
static int gRecent[12]; static int gRecentN = 0;
static int gCat = 0;
static UIWindow *gPanelWin = nil, *gFloatWin = nil;
static UIView *gPanel = nil, *gScroll = nil, *gFloatBtn = nil;
static UILabel *gStatus = nil;
static BOOL gPanelOpen = NO;
static BOOL gWantPanel = NO, gWantFloat = NO;
static id gHandler = nil;

static id ZEC(CGFloat r, CGFloat g, CGFloat b, CGFloat a) {
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}
static id ZEFaceColor(int f) {
    switch (f) {
        case 1: return ZEC(0.45,0.95,0.55,1);
        case 2: return ZEC(1,0.72,0.82,1);
        case 3: return ZEC(0.55,0.8,1,1);
        case 4: return ZEC(1,0.5,0.42,1);
        case 5: return ZEC(0.96,0.97,0.98,1);
        default: return ZEC(1,0.85,0.35,1);
    }
}
static id ZEPanelColor(void) {
    switch (pPanelColor) {
        case 1: return ZEC(0.05,0.22,0.1,0.97);
        case 2: return ZEC(0.05,0.12,0.3,0.97);
        case 3: return ZEC(0.3,0.08,0.2,0.97);
        case 4: return ZEC(0.96,0.97,0.98,0.98);
        default: return ZEC(0.09,0.09,0.11,0.97);
    }
}
static id ZETextColor(void) {
    return pPanelColor == 4 ? ZEC(0.08,0.08,0.1,1) : [UIColor whiteColor];
}
static CAShapeLayer *ZEShape(id parent, id fill, id stroke, double lw) {
    CAShapeLayer *l = [CAShapeLayer layer];
    [l setFillColor:fill ? [fill CGColor] : [[UIColor clearColor] CGColor]];
    [l setStrokeColor:stroke ? [stroke CGColor] : [[UIColor clearColor] CGColor]];
    [l setLineWidth:lw];
    [l setLineCap:[NSString stringWithUTF8String:"round"]];
    [l setLineJoin:[NSString stringWithUTF8String:"round"]];
    [parent addSublayer:l];
    return l;
}
// Draw one original vector face into a cell view (size s).
static void ZEDrawFace(UIView *cell, int idx, double s) {
    const ZEEmoji *e = &kEmoji[idx];
    double c = s / 2, r = s * 0.42;
    id ink = ZEC(0.12,0.1,0.08,1);
    id green = ZEC(0.19,0.82,0.35,1);
    BOOL noto = (pFaceStyle == 1);
    id faceCol = (noto && e->face == 0) ? ZEC(1,0.82,0.25,1) : ZEFaceColor(e->face);
    CAShapeLayer *face = ZEShape([cell layer], faceCol, ink, noto ? 2.8 : 1.6);
    [face setFrame:CGRectMake(0,0,s,s)];
    [face setPath:[[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c-r,c-r,2*r,2*r)] CGPath]];
    // shine
    CAShapeLayer *shine = ZEShape([cell layer], ZEC(1,1,1,noto ? 0.0 : 0.35), nil, 0);
    [shine setFrame:CGRectMake(0,0,s,s)];
    [shine setPath:[[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c-r*0.55,c-r*0.78,r*0.7,r*0.42)] CGPath]];
    double ex = r * 0.38, ey = c - r * 0.18;
    CAShapeLayer *eyes = ZEShape([cell layer], ink, ink, 2.4);
    [eyes setFrame:CGRectMake(0,0,s,s)];
    UIBezierPath *ep = [UIBezierPath bezierPath];
    UIBezierPath *ef = [UIBezierPath bezierPath];
    for (int side = -1; side <= 1; side += 2) {
        double x = c + side * ex;
        if (e->extra == 4) continue; // shades drawn later
        switch (e->eyes) {
            case 1: [ep addArcWithCenter:CGPointMake(x,ey+2) radius:4.5 startAngle:3.4 endAngle:6.0 clockwise:YES]; break;
            case 2: { // heart
                [ef moveToPoint:CGPointMake(x,ey+5)];
                [ef addCurveToPoint:CGPointMake(x-6,ey-2) controlPoint1:CGPointMake(x-7,ey+1) controlPoint2:CGPointMake(x-4,ey-6)];
                [ef addCurveToPoint:CGPointMake(x,ey-1) controlPoint1:CGPointMake(x-1.5,ey-5) controlPoint2:CGPointMake(x,ey-3)];
                [ef addCurveToPoint:CGPointMake(x+6,ey-2) controlPoint1:CGPointMake(x,ey-3) controlPoint2:CGPointMake(x+1.5,ey-5)];
                [ef addCurveToPoint:CGPointMake(x,ey+5) controlPoint1:CGPointMake(x+4,ey-6) controlPoint2:CGPointMake(x+7,ey+1)];
                [ef closePath]; break; }
            case 3: { // star
                for (int i = 0; i < 10; i++) {
                    double a = -1.57 + i * 0.628, rr = (i % 2) ? 2.6 : 6.2;
                    double px = x + rr * cos(a), py = ey + rr * sin(a);
                    if (i == 0) [ef moveToPoint:CGPointMake(px,py)]; else [ef addLineToPoint:CGPointMake(px,py)];
                }
                [ef closePath]; break; }
            case 4:
                [ep moveToPoint:CGPointMake(x-4,ey-4)]; [ep addLineToPoint:CGPointMake(x+4,ey+4)];
                [ep moveToPoint:CGPointMake(x+4,ey-4)]; [ep addLineToPoint:CGPointMake(x-4,ey+4)]; break;
            case 5:
                if (side < 0) [ef appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(x-3,ey-4,6,8)]];
                else { [ep moveToPoint:CGPointMake(x-5,ey)]; [ep addLineToPoint:CGPointMake(x+5,ey)]; }
                break;
            case 6:
                [ep addArcWithCenter:CGPointMake(x,ey-2) radius:4.5 startAngle:0.3 endAngle:2.8 clockwise:YES]; break;
            case 7: // raised brow + dot
                [ef appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(x-3,ey-3,6,7)]];
                [ep moveToPoint:CGPointMake(x-6,ey-9)]; [ep addLineToPoint:CGPointMake(x+6,ey-6)]; break;
            default:
                [ef appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(x-3,ey-4,6,8)]]; break;
        }
    }
    [eyes setPath:[ep CGPath]];
    CAShapeLayer *eyeFill = ZEShape([cell layer], e->eyes == 2 ? ZEC(1,0.25,0.4,1) : ink, nil, 0);
    [eyeFill setFrame:CGRectMake(0,0,s,s)];
    [eyeFill setPath:[ef CGPath]];
    // mouth
    double my = c + r * 0.34;
    CAShapeLayer *mouth = ZEShape([cell layer], nil, ink, 2.6);
    [mouth setFrame:CGRectMake(0,0,s,s)];
    UIBezierPath *mp = [UIBezierPath bezierPath];
    UIBezierPath *mf = [UIBezierPath bezierPath];
    switch (e->mouth) {
        case 1: case 2:
            [mf addArcWithCenter:CGPointMake(c,my-3) radius:r*0.42 startAngle:0.15 endAngle:2.99 clockwise:YES];
            [mf closePath]; break;
        case 3: [mp moveToPoint:CGPointMake(c-8,my)]; [mp addLineToPoint:CGPointMake(c+8,my)]; break;
        case 4: [mp addArcWithCenter:CGPointMake(c,my+9) radius:r*0.4 startAngle:3.5 endAngle:5.9 clockwise:YES]; break;
        case 5: [mf appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c-5,my-5,10,12)]]; break;
        case 6:
            [mp addArcWithCenter:CGPointMake(c,my-4) radius:r*0.42 startAngle:0.2 endAngle:2.94 clockwise:YES];
            [mf appendPath:[UIBezierPath bezierPathWithRoundedRect:CGRectMake(c-5,my+4,10,11) cornerRadius:5]]; break;
        case 7:
            [mp moveToPoint:CGPointMake(c-9,my+2)];
            [mp addQuadCurveToPoint:CGPointMake(c+10,my-3) controlPoint:CGPointMake(c+2,my+5)]; break;
        case 8:
            [mp addArcWithCenter:CGPointMake(c+4,my) radius:4 startAngle:1.2 endAngle:5.1 clockwise:YES]; break;
        default:
            [mp addArcWithCenter:CGPointMake(c,my-5) radius:r*0.45 startAngle:0.35 endAngle:2.79 clockwise:YES]; break;
    }
    [mouth setPath:[mp CGPath]];
    CAShapeLayer *mouthFill = ZEShape([cell layer],
        e->mouth == 6 ? ZEC(1,0.45,0.55,1) : ZEC(0.45,0.15,0.12,1), nil, 0);
    [mouthFill setFrame:CGRectMake(0,0,s,s)];
    [mouthFill setPath:[mf CGPath]];
    // extras
    CAShapeLayer *x = ZEShape([cell layer], nil, green, 2.6);
    [x setFrame:CGRectMake(0,0,s,s)];
    UIBezierPath *xp = [UIBezierPath bezierPath];
    UIBezierPath *xf = [UIBezierPath bezierPath];
    id xfill = green;
    switch (e->extra) {
        case 1: xfill = ZEC(1,0.55,0.6,0.75);
            [xf appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c-r*0.82,my-7,11,7)]];
            [xf appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c+r*0.82-11,my-7,11,7)]]; break;
        case 2: xfill = ZEC(0.35,0.75,1,1);
            [xf moveToPoint:CGPointMake(c-ex,ey+7)];
            [xf addCurveToPoint:CGPointMake(c-ex-4,ey+18) controlPoint1:CGPointMake(c-ex-4,ey+12) controlPoint2:CGPointMake(c-ex-4,ey+15)];
            [xf addCurveToPoint:CGPointMake(c-ex+4,ey+18) controlPoint1:CGPointMake(c-ex+4,ey+15) controlPoint2:CGPointMake(c-ex+4,ey+12)];
            [xf closePath]; break;
        case 3: xfill = ZEC(0.35,0.75,1,1);
            [xf appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(c+r*0.62,c-r*0.95,8,11)]]; break;
        case 4: xfill = ZEC(0.08,0.08,0.1,1);
            [xf appendPath:[UIBezierPath bezierPathWithRoundedRect:CGRectMake(c-r*0.78,ey-8,r*0.68,15) cornerRadius:6]];
            [xf appendPath:[UIBezierPath bezierPathWithRoundedRect:CGRectMake(c+r*0.1,ey-8,r*0.68,15) cornerRadius:6]];
            [xp moveToPoint:CGPointMake(c-r*0.1,ey-3)]; [xp addLineToPoint:CGPointMake(c+r*0.1,ey-3)]; break;
        case 5: // ZTR Z badge bottom-right
            xfill = green;
            [xf appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(s-19,s-19,17,17)]];
            [xp moveToPoint:CGPointMake(s-15,s-15)]; [xp addLineToPoint:CGPointMake(s-6,s-15)];
            [xp addLineToPoint:CGPointMake(s-15,s-6)]; [xp addLineToPoint:CGPointMake(s-6,s-6)]; break;
        case 6: xfill = ZEC(1,0.25,0.4,1);
            [xf moveToPoint:CGPointMake(c+r*0.72,c-r*0.55)];
            [xf addCurveToPoint:CGPointMake(c+r*0.72-7,c-r*0.72) controlPoint1:CGPointMake(c+r*0.72-8,c-r*0.62) controlPoint2:CGPointMake(c+r*0.72-4,c-r*0.82)];
            [xf addCurveToPoint:CGPointMake(c+r*0.72,c-r*0.68) controlPoint1:CGPointMake(c+r*0.72-1,c-r*0.78) controlPoint2:CGPointMake(c+r*0.72,c-r*0.74)];
            [xf addCurveToPoint:CGPointMake(c+r*0.72+7,c-r*0.72) controlPoint1:CGPointMake(c+r*0.72,c-r*0.74) controlPoint2:CGPointMake(c+r*0.72+1,c-r*0.78)];
            [xf addCurveToPoint:CGPointMake(c+r*0.72,c-r*0.55) controlPoint1:CGPointMake(c+r*0.72+4,c-r*0.82) controlPoint2:CGPointMake(c+r*0.72+8,c-r*0.62)];
            [xf closePath]; break;
        case 7:
            [xp moveToPoint:CGPointMake(c+r*0.55,c-r*0.85)]; [xp addLineToPoint:CGPointMake(c+r*0.8,c-r*0.6)];
            [xp moveToPoint:CGPointMake(c+r*0.8,c-r*0.85)]; [xp addLineToPoint:CGPointMake(c+r*0.55,c-r*0.6)]; break;
        case 8: {
            UILabel *z = [[UILabel alloc] initWithFrame:CGRectMake(c+r*0.45,c-r*1.05,26,18)];
            [z setText:[NSString stringWithUTF8String:"Zzz"]];
            [z setFont:[UIFont systemFontOfSize:13 weight:0.7]];
            [z setTextColor:ZEC(0.35,0.6,1,1)];
            [z setUserInteractionEnabled:NO];
            [cell addSubview:z]; break; }
        default: break;
    }
    [x setPath:[xp CGPath]];
    [x setStrokeColor:[(e->extra == 5 ? [UIColor whiteColor] : green) CGColor]];
    CAShapeLayer *xFill = ZEShape([cell layer], xfill, nil, 0);
    [xFill setFrame:CGRectMake(0,0,s,s)];
    [xFill setPath:[xf CGPath]];
    if (e->extra == 5) { // white Z over green badge: redraw stroke on top
        CAShapeLayer *zt = ZEShape([cell layer], nil, [UIColor whiteColor], 2.2);
        [zt setFrame:CGRectMake(0,0,s,s)];
        [zt setPath:[xp CGPath]];
    }
}

static void ZEStatus(const char *txt) {
    if (gStatus) [gStatus setText:[NSString stringWithUTF8String:txt]];
}
static id ZEPasteboard(void) {
    Class c = objc_getClass("UIPasteboard");
    return c ? objc_msgSend((id)c, sel_registerName("generalPasteboard")) : nil;
}
static void ZECopyUnicode(int idx) {
    @try {
        id pb = ZEPasteboard();
        if (pb) RMsgId(pb, "setString:", [NSString stringWithUTF8String:kEmoji[idx].uni]);
        char buf[96];
        snprintf(buf, sizeof(buf), "Copied %s — paste in any chat", kEmoji[idx].name);
        ZEStatus(buf);
    } @catch (id e) { ZEStatus("Copy failed"); }
}
static void ZECopyImage(UIView *cell, int idx) {
    @try {
        void *h = dlopen("/System/Library/Frameworks/UIKit.framework/UIKit", 1);
        if (!h) { ZECopyUnicode(idx); return; }
        typedef void (*BeginFn)(CGSize, BOOL, CGFloat);
        typedef void *(*CtxFn)(void);
        typedef id (*ImgFn)(void);
        typedef void (*EndFn)(void);
        BeginFn begin = (BeginFn)dlsym(h, "UIGraphicsBeginImageContextWithOptions");
        CtxFn ctx = (CtxFn)dlsym(h, "UIGraphicsGetCurrentContext");
        ImgFn img = (ImgFn)dlsym(h, "UIGraphicsGetImageFromCurrentImageContext");
        EndFn end = (EndFn)dlsym(h, "UIGraphicsEndImageContext");
        if (!begin || !ctx || !img || !end) { ZECopyUnicode(idx); return; }
        CGRect f = [cell frame];
        begin(CGSizeMake(f.size.width, f.size.height), NO, 3.0);
        [[cell layer] renderInContext:ctx()];
        id image = img();
        end();
        id pb = ZEPasteboard();
        if (pb && image) {
            RMsgId(pb, "setImage:", image);
            char buf[96];
            snprintf(buf, sizeof(buf), "Copied %s image — paste in chat", kEmoji[idx].name);
            ZEStatus(buf);
        } else ZECopyUnicode(idx);
    } @catch (id e) { ZECopyUnicode(idx); }
}
static void ZEAddRecent(int idx) {
    int out[12], n = 0;
    out[n++] = idx;
    for (int i = 0; i < gRecentN && n < 12; i++)
        if (gRecent[i] != idx) out[n++] = gRecent[i];
    for (int i = 0; i < n; i++) gRecent[i] = out[i];
    gRecentN = n;
}

@interface ZEmojiHandler : NSObject
- (void)cellTap:(id)g;
- (void)cellLong:(id)g;
- (void)catTap:(id)g;
- (void)closeTap:(id)g;
- (void)floatTap:(id)g;
@end
static void ZEBuildGrid(void);
static void ZEShowPanel(BOOL show);
@implementation ZEmojiHandler
- (void)cellTap:(id)g {
    @try {
        UIView *cell = [g view];
        int idx = (int)[cell tag];
        if (idx < 0 || idx >= ZE_COUNT) return;
        ZEAddRecent(idx);
        if (pCopyImageTap) ZECopyImage(cell, idx); else ZECopyUnicode(idx);
    } @catch (id e) {}
}
- (void)cellLong:(id)g {
    @try {
        if ([g state] != 1) return;
        UIView *cell = [g view];
        int idx = (int)[cell tag];
        if (idx < 0 || idx >= ZE_COUNT) return;
        ZEAddRecent(idx);
        ZECopyImage(cell, idx);
    } @catch (id e) {}
}
- (void)catTap:(id)g {
    @try { gCat = (int)[[g view] tag]; ZEBuildGrid(); } @catch (id e) {}
}
- (void)closeTap:(id)g { ZEShowPanel(NO); }
- (void)floatTap:(id)g { ZEShowPanel(!gPanelOpen); }
@end

static UIWindow *ZEMakeWindow(CGRect f) {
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
static UILabel *ZELabel(UIView *parent, CGRect f, const char *txt, double size, double weight, NSInteger align) {
    UILabel *l = [[UILabel alloc] initWithFrame:f];
    [l setText:[NSString stringWithUTF8String:txt]];
    [l setFont:[UIFont systemFontOfSize:size weight:weight]];
    [l setTextColor:ZETextColor()];
    [l setTextAlignment:align];
    [l setUserInteractionEnabled:NO];
    [parent addSubview:l];
    return l;
}
static void ZEBuildGrid(void) {
    if (!gScroll) return;
    @try {
        id subs = [gScroll subviews];
        if (subs) ((void (*)(id, SEL, SEL))objc_msgSend)(subs, sel_registerName("makeObjectsPerformSelector:"), sel_registerName("removeFromSuperview"));
        double cell = 58 * pPanelSize, gap = 8;
        CGRect sf = [gScroll frame];
        int cols = (int)((sf.size.width + gap) / (cell + gap));
        if (cols < 3) cols = 3;
        int shown = 0;
        for (int n = 0; n < ZE_COUNT; n++) {
            int idx = n;
            if (gCat == 4) { if (n >= gRecentN) break; idx = gRecent[n]; }
            else if (kEmoji[idx].cat != gCat) continue;
            int col = shown % cols, row = shown / cols;
            UIView *cellV = [[UIView alloc] initWithFrame:
                CGRectMake(col * (cell + gap), row * (cell + gap), cell, cell)];
            [cellV setBackgroundColor:[UIColor clearColor]];
            [cellV setTag:idx];
            ZEDrawFace(cellV, idx, cell);
            UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]
                initWithTarget:gHandler action:sel_registerName("cellTap:")];
            [cellV addGestureRecognizer:tap];
            UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc]
                initWithTarget:gHandler action:sel_registerName("cellLong:")];
            [lp setMinimumPressDuration:0.45];
            [cellV addGestureRecognizer:lp];
            [gScroll addSubview:cellV];
            shown++;
        }
        if (shown == 0)
            ZELabel(gScroll, CGRectMake(0, 10, sf.size.width, 22),
                    gCat == 4 ? "No recent yet — tap a face" : "Nothing here", 13, 0.4, 1);
        int rows = (shown + cols - 1) / cols;
        SEL q = sel_registerName("setContentSize:");
        if ([gScroll respondsToSelector:q])
            ((void (*)(id, SEL, CGSize))objc_msgSend)(gScroll, q,
                CGSizeMake(sf.size.width, rows * (cell + gap) + 6));
    } @catch (id e) {}
}
static void ZECreate(void *unused) {
    (void)unused;
    @try {
        if (!gHandler) gHandler = [[ZEmojiHandler alloc] init];
        CGRect b = [[UIScreen mainScreen] bounds];
        double W = b.size.width, H = b.size.height;
        if (gWantPanel && !gPanelWin) {
            double pw = (W - 24) * pPanelSize; if (pw > W - 16) pw = W - 16;
            double ph = 430 * pPanelSize; if (ph > H - 120) ph = H - 120;
            gPanelWin = ZEMakeWindow(CGRectMake((W - pw) / 2, H - ph - 28, pw, ph));
            gPanel = [[UIView alloc] initWithFrame:CGRectMake(0, 0, pw, ph)];
            [[gPanel layer] setCornerRadius:26];
            [[gPanel layer] setMasksToBounds:YES];
            [[gPanel layer] setShadowColor:[ZEC(0,0,0,1) CGColor]];
            [[gPanel layer] setShadowOpacity:0.35];
            [[gPanel layer] setShadowRadius:18];
            [[gPanel layer] setShadowOffset:CGSizeMake(0, 6)];
            [[[gPanelWin rootViewController] view] addSubview:gPanel];
            ZELabel(gPanel, CGRectMake(18, 12, pw - 70, 26), "ZEmoji Noto by ZTR", 19, 0.7, 0);
            ZELabel(gPanel, CGRectMake(18, 38, pw - 36, 18),
                    "Tap = copy emoji · Long-press = copy drawn image", 11.5, 0.35, 0);
            UIView *close = [[UIView alloc] initWithFrame:CGRectMake(pw - 48, 10, 36, 36)];
            [close setBackgroundColor:ZEC(0.5,0.5,0.55,0.35)];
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
            const char *cats[5] = {"Faces", "Love", "Cool", "ZTR", "Recent"};
            double cw = (pw - 36 - 4 * 6) / 5;
            for (int i = 0; i < 5; i++) {
                UIView *chip = [[UIView alloc] initWithFrame:
                    CGRectMake(18 + i * (cw + 6), 64, cw, 30)];
                [chip setBackgroundColor:ZEC(0.19,0.82,0.35,0.22)];
                [[chip layer] setCornerRadius:15];
                [[chip layer] setMasksToBounds:YES];
                [chip setTag:i];
                UILabel *cl = [[UILabel alloc] initWithFrame:CGRectMake(0, 6, cw, 18)];
                [cl setText:[NSString stringWithUTF8String:cats[i]]];
                [cl setFont:[UIFont systemFontOfSize:12.5 weight:0.6]];
                [cl setTextAlignment:1];
                [cl setUserInteractionEnabled:NO];
                [chip addSubview:cl];
                [chip addGestureRecognizer:[[UITapGestureRecognizer alloc]
                    initWithTarget:gHandler action:sel_registerName("catTap:")]];
                [gPanel addSubview:chip];
            }
            gScroll = RNewFrame("UIScrollView", CGRectMake(18, 104, pw - 36, ph - 148));
            if (!gScroll) gScroll = [[UIView alloc] initWithFrame:CGRectMake(18, 104, pw - 36, ph - 148)];
            [gPanel addSubview:gScroll];
            gStatus = ZELabel(gPanel, CGRectMake(18, ph - 38, pw - 36, 22),
                              "Noto font: Settings > EmojiFontManager > ZEmojiNoto", 12, 0.45, 1);
        }
        if (gPanel) { [gPanel setBackgroundColor:ZEPanelColor()]; ZEBuildGrid(); }
        if (gWantFloat && !gFloatWin) {
            gFloatWin = ZEMakeWindow(CGRectMake(W - 68, H * 0.62, 54, 54));
            gFloatBtn = [[UIView alloc] initWithFrame:CGRectMake(1, 1, 52, 52)];
            [gFloatBtn setBackgroundColor:ZEC(0.19,0.82,0.35,0.96)];
            [[gFloatBtn layer] setCornerRadius:26];
            [[gFloatBtn layer] setMasksToBounds:YES];
            [[gFloatBtn layer] setShadowColor:[ZEC(0,0,0,1) CGColor]];
            [[gFloatBtn layer] setShadowOpacity:0.3];
            [[gFloatBtn layer] setShadowRadius:10];
            [[gFloatBtn layer] setShadowOffset:CGSizeMake(0, 4)];
            // mini drawn face on the button
            UIView *mini = [[UIView alloc] initWithFrame:CGRectMake(8, 8, 36, 36)];
            [mini setUserInteractionEnabled:NO];
            ZEDrawFace(mini, 28, 36);
            [gFloatBtn addSubview:mini];
            [gFloatBtn addGestureRecognizer:[[UITapGestureRecognizer alloc]
                initWithTarget:gHandler action:sel_registerName("floatTap:")]];
            [[[gFloatWin rootViewController] view] addSubview:gFloatBtn];
        }
        if (gFloatWin) [gFloatWin setHidden:!(pEnabled && pFloating)];
        if (!pEnabled) ZEShowPanel(NO);
        else if (pOpenPanel) ZEShowPanel(YES);
    } @catch (id e) {}
}
static void ZEShowPanel(BOOL show) {
    gPanelOpen = show;
    if (show && !gPanelWin) { gWantPanel = YES; ZECreate(0); }
    if (gPanelWin) [gPanelWin setHidden:!show];
}
static void ZELazyOpen(void *u) { (void)u; @try { ZELoadPrefs(); if (pEnabled && pOpenPanel) ZEShowPanel(YES); } @catch (id e) {} }
static void ZELazyFloat(void *u) { (void)u; @try { ZELoadPrefs(); if (pEnabled && pFloating) { gWantFloat = YES; ZECreate(0); } } @catch (id e) {} }
static void ZEPrefsChanged(const void *center, void *observer, CFStringRef name,
                           const void *object, const void *userInfo) {
    (void)center; (void)observer; (void)name; (void)object; (void)userInfo;
    @try {
        ZELoadPrefs();
        if (!pEnabled) { dispatch_async_f(&_dispatch_main_q, 0, ZECreate); return; }
        if (pOpenPanel) dispatch_async_f(&_dispatch_main_q, 0, ZELazyOpen);
        if (pFloating && !gFloatWin)
            dispatch_after_f(dispatch_time(0, 10000LL * 1000000LL), &_dispatch_main_q, 0, ZELazyFloat);
        else if (gFloatWin) dispatch_async_f(&_dispatch_main_q, 0, ZECreate);
    } @catch (id e) {}
}
__attribute__((constructor))
static void ZEmojiInit(void) {
    // 1.1 Safe Mode fix: constructor creates NO window/UI. Only a prefs
    // observer; floating button (default OFF) is created after a 10s
    // delay only if the user enabled it; panel only via Settings toggle.
    @try {
        ZELoadPrefs();
        CFStringRef name = ZEStr("com.ztr.zemoji/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                        0, ZEPrefsChanged, name, 0, 4);
        CFRelease(name);
        if (pEnabled && pFloating)
            dispatch_after_f(dispatch_time(0, 10000LL * 1000000LL), &_dispatch_main_q, 0, ZELazyFloat);
    } @catch (id e) {}
}
