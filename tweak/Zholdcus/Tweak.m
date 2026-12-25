void *memcpy(void *, const void *, unsigned long);
// Zholdcus 1.0.1 SAFE by taym/ZTR — original iOS 16-18 style hold-to-
// customize Lock Screen for iOS 15. Long-press the Lock Screen ->
// wallpaper carousel (centre card + side peeks), dots, Customize/+,
// Focus pill, clock/date/widgets on card, customize sheet (clock
// font/colour, widget slots, wallpaper style, depth), add-wallpaper
// grid. No Apple code/assets: all wallpapers drawn procedurally.
// Safety: NO window at startup, nothing blocks touches when idle.
// Long-press recognizer is added (guarded) to the CoverSheet view;
// panel window exists only while open, X chip + swipe-down + auto-
// close always exit. Settings > Zholdcus > Open Customize is the
// fallback if the private class is absent on this build.
#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#include <time.h>
#include <string.h>
#include <stdio.h>
#include <math.h>
#else
typedef signed char BOOL;
typedef long NSInteger;
typedef unsigned long NSUInteger;
typedef double CGFloat;
typedef struct { CGFloat x, y; } CGPoint;
typedef struct { CGFloat width, height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
typedef struct { CGFloat a, b, c, d, tx, ty; } CGAffineTransform;
static inline CGRect CGRectMake(CGFloat x, CGFloat y, CGFloat w, CGFloat h){CGRect r;r.origin.x=x;r.origin.y=y;r.size.width=w;r.size.height=h;return r;}
static inline CGPoint CGPointMake(CGFloat x, CGFloat y){CGPoint p;p.x=x;p.y=y;return p;}
static inline CGSize CGSizeMake(CGFloat w, CGFloat h){CGSize s;s.width=w;s.height=h;return s;}
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
typedef struct objc_class *Class;
typedef struct objc_selector *SEL;
typedef struct objc_method *Method;
SEL sel_registerName(const char *s);
Class objc_getClass(const char *n);
Method class_getInstanceMethod(Class c, SEL s);
void method_exchangeImplementations(Method a, Method b);
typedef void *IMP;
IMP method_getImplementation(Method m);
IMP method_setImplementation(Method m, IMP imp);
id objc_msgSend(id s, SEL o, ...);
double sin(double); double cos(double); double fabs(double); static double fmod(double a,double b){long q=(long)(a/b);return a-q*b;}
typedef long time_t;
struct tm{int tm_sec,tm_min,tm_hour,tm_mday,tm_mon,tm_year,tm_wday,tm_yday,tm_isdst;long tm_gmtoff;const char*tm_zone;};
time_t time(time_t*); struct tm*localtime(const time_t*);
int snprintf(char*,unsigned long,const char*,...);
@interface NSObject{Class isa;} + (id)alloc; - (id)init; - (BOOL)respondsToSelector:(SEL)s; @end
@interface NSString : NSObject + (id)stringWithUTF8String:(const char*)s; + (id)stringWithFormat:(id)f,...; @end
@interface NSNumber : NSObject - (BOOL)boolValue; - (double)doubleValue; + (id)numberWithDouble:(double)v; @end
@interface UIColor : NSObject + (id)blackColor; + (id)clearColor; + (id)whiteColor;
+ (id)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a; - (void*)CGColor; @end
@interface CALayer : NSObject + (id)layer; - (void)setFrame:(CGRect)f; - (void)setCornerRadius:(CGFloat)r;
- (void)setMasksToBounds:(BOOL)m; - (void)setBorderWidth:(CGFloat)w; - (void)setBorderColor:(void*)c;
- (void)addSublayer:(id)l; - (void)setPath:(void*)p; - (void)setStrokeColor:(void*)c;
- (void)setFillColor:(void*)c; - (void)setLineWidth:(CGFloat)w; - (void)setLineCap:(id)c;
- (void)setOpacity:(float)o; - (void)setShadowColor:(void*)c; - (void)setShadowOpacity:(float)o;
- (void)setShadowRadius:(CGFloat)r; - (void)setShadowOffset:(CGSize)s; @end
@interface CAShapeLayer : CALayer @end
@interface CAGradientLayer : CALayer + (id)layer; - (void)setColors:(id)c; - (void)setStartPoint:(CGPoint)p; - (void)setEndPoint:(CGPoint)p; @end
@interface NSArray : NSObject + (id)arrayWithObjects:(id)a,...; @end
@interface UIBezierPath : NSObject + (id)bezierPath; + (id)bezierPathWithOvalInRect:(CGRect)r;
+ (id)bezierPathWithRoundedRect:(CGRect)r cornerRadius:(CGFloat)c;
- (void)moveToPoint:(CGPoint)p; - (void)addLineToPoint:(CGPoint)p;
- (void)addQuadCurveToPoint:(CGPoint)p controlPoint:(CGPoint)c;
- (void)addArcWithCenter:(CGPoint)c radius:(CGFloat)r startAngle:(CGFloat)a endAngle:(CGFloat)b clockwise:(BOOL)cw;
- (void)closePath; - (void*)CGPath; @end
@interface UIView : NSObject - (id)initWithFrame:(CGRect)f; - (void)setFrame:(CGRect)f; - (CGRect)frame;
- (void)setCenter:(CGPoint)p; - (void)setTransform:(CGAffineTransform)t;
- (void)setBackgroundColor:(id)c; - (void)setUserInteractionEnabled:(BOOL)e;
- (void)setHidden:(BOOL)h; - (BOOL)isHidden; - (void)setAlpha:(CGFloat)a;
- (void)addSubview:(id)v; - (void)removeFromSuperview; - (id)subviews; - (NSUInteger)count; - (id)objectAtIndex:(NSUInteger)i;
- (void)addGestureRecognizer:(id)g; - (id)layer; - (void)setTag:(NSInteger)t; - (NSInteger)tag;
- (void)bringSubviewToFront:(id)v;
+ (void)animateWithDuration:(double)d delay:(double)dl options:(NSUInteger)o animations:(void(^)(void))a completion:(void(^)(BOOL))c;
@end
@interface UILabel : UIView - (void)setText:(id)t; - (void)setTextColor:(id)c; - (void)setFont:(id)f;
- (void)setTextAlignment:(NSInteger)a; - (void)setNumberOfLines:(NSInteger)n; @end
@interface UIButton : UIView + (id)buttonWithType:(NSInteger)t; - (void)setTitle:(id)t forState:(NSUInteger)s;
- (void)setTitleColor:(id)c forState:(NSUInteger)s; - (id)titleLabel;
- (void)addTarget:(id)t action:(SEL)a forControlEvents:(NSUInteger)e; @end
@interface UIFont : NSObject + (id)systemFontOfSize:(CGFloat)s weight:(CGFloat)w;
+ (id)fontWithName:(id)n size:(CGFloat)s; + (id)monospacedDigitSystemFontOfSize:(CGFloat)s weight:(CGFloat)w; @end
@interface UIViewController : NSObject - (id)view; @end
@interface UIWindow : UIView - (void)setWindowLevel:(double)l; - (void)setRootViewController:(id)v;
- (id)windowScene; - (void)setWindowScene:(id)s; - (void)_setSecure:(BOOL)s; @end
@interface UIScreen : NSObject + (id)mainScreen; - (CGRect)bounds; @end
@interface UIDevice : NSObject + (id)currentDevice; - (void)setBatteryMonitoringEnabled:(BOOL)e;
- (float)batteryLevel; - (NSInteger)batteryState; @end
@interface UIApplication : NSObject + (id)sharedApplication; - (id)keyWindow; @end
@interface UIGestureRecognizer : NSObject - (id)initWithTarget:(id)t action:(SEL)a; - (NSInteger)state; - (id)view; @end
@interface UITapGestureRecognizer : UIGestureRecognizer @end
@interface UILongPressGestureRecognizer : UIGestureRecognizer - (void)setMinimumPressDuration:(double)d; @end
@interface UISwipeGestureRecognizer : UIGestureRecognizer - (void)setDirection:(NSUInteger)d; @end
@interface UIPanGestureRecognizer : UIGestureRecognizer - (CGPoint)translationInView:(id)v; - (CGPoint)velocityInView:(id)v; @end
@interface UIBlurEffect : NSObject + (id)effectWithStyle:(NSInteger)s; @end
@interface UIVisualEffectView : UIView - (id)initWithEffect:(id)e; - (id)contentView; @end
@interface NSTimer : NSObject + (id)scheduledTimerWithTimeInterval:(double)t target:(id)g selector:(SEL)s userInfo:(id)u repeats:(BOOL)r; - (void)invalidate; @end
#endif
typedef const void *CFStringRef; typedef const void *CFTypeRef;
CFStringRef CFStringCreateWithCString(const void*a,const char*s,unsigned int e);
CFTypeRef CFPreferencesCopyAppValue(CFStringRef k,CFStringRef a);
void CFPreferencesSetAppValue(CFStringRef k,CFTypeRef v,CFStringRef a);
unsigned char CFPreferencesAppSynchronize(CFStringRef a);
void CFRelease(CFTypeRef c);
const void *CFNotificationCenterGetDarwinNotifyCenter(void);
typedef void (*CFNotificationCallback)(const void*,void*,CFStringRef,const void*,const void*);
void CFNotificationCenterAddObserver(const void*,const void*,CFNotificationCallback,CFStringRef,const void*,NSInteger);
extern void *_dispatch_main_q; typedef void (*dispatch_function_t)(void*);
long long dispatch_time(long long,long long);
void dispatch_after_f(long long,void*,void*,dispatch_function_t);
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZStr(const char*s){return CFStringCreateWithCString(0,s,kCFStringEncodingUTF8);}
static id ZC(CGFloat r,CGFloat g,CGFloat b,CGFloat a){return [UIColor colorWithRed:r green:g blue:b alpha:a];}
static CGAffineTransform ZScale(CGFloat s){CGAffineTransform t;t.a=s;t.b=0;t.c=0;t.d=s;t.tx=0;t.ty=0;return t;}

// ---- prefs ----
static BOOL gBetaHold=NO,gEnabled=YES,gHaptic=YES,gBlur=YES,gDots=YES,gFocus=YES,gDepth=YES,gWidgets=YES,g24h=NO;
static double gHold=0.55,gDim=0.55,gRadius=44,gCardScale=1.0,gPeek=26,gClockSize=76,gWeight=0.62,gAutoClose=90,gAnim=0.45;
static int gIndex=0,gFont=0,gColor=0,gStyle=0,gWidgetSet=0;
static double ZPrefD(const char*k,double d,double lo,double hi){
  CFStringRef a=ZStr("com.ztr.zholdcus"),kk=ZStr(k);CFTypeRef v=CFPreferencesCopyAppValue(kk,a);double r=d;
  if(v){r=[(__bridge NSNumber*)v doubleValue];CFRelease(v);}CFRelease(kk);CFRelease(a);
  return r<lo?lo:(r>hi?hi:r);}
static void ZSaveD(const char*k,double v){
  CFStringRef a=ZStr("com.ztr.zholdcus"),kk=ZStr(k);
  CFPreferencesSetAppValue(kk,(__bridge CFTypeRef)[NSNumber numberWithDouble:v],a);
  CFPreferencesAppSynchronize(a);CFRelease(kk);CFRelease(a);}
static void ZLoadPrefs(void){
  gEnabled=ZPrefD("enabled",1,0,1)>0.5;gBetaHold=ZPrefD("betaHold",0,0,1)>0.5;gHaptic=ZPrefD("haptic",1,0,1)>0.5;
  gBlur=ZPrefD("blur",1,0,1)>0.5;gDots=ZPrefD("dots",1,0,1)>0.5;
  gFocus=ZPrefD("focusPill",1,0,1)>0.5;gDepth=ZPrefD("depth",1,0,1)>0.5;
  gWidgets=ZPrefD("widgets",1,0,1)>0.5;g24h=ZPrefD("clock24h",0,0,1)>0.5;
  gHold=ZPrefD("holdDuration",0.55,0.3,1.2);gDim=ZPrefD("dim",0.55,0,0.9);
  gRadius=ZPrefD("cardRadius",44,20,60);gCardScale=ZPrefD("cardScale",1,0.85,1.08);
  gPeek=ZPrefD("peek",26,0,60);gClockSize=ZPrefD("clockSize",76,52,96);
  gWeight=ZPrefD("fontWeight",0.62,0.1,0.95);gAutoClose=ZPrefD("autoClose",90,0,300);
  gAnim=ZPrefD("animSpeed",0.45,0.15,1.0);
  gIndex=(int)ZPrefD("wallpaper",0,0,6);gFont=(int)ZPrefD("clockFont",0,0,7);
  gColor=(int)ZPrefD("clockColor",0,0,7);gStyle=(int)ZPrefD("wallStyle",0,0,3);
  gWidgetSet=(int)ZPrefD("widgetSet",0,0,3);}
static void ZHaptic(void){if(!gHaptic)return;@try{Class c=objc_getClass("UIImpactFeedbackGenerator");
  if(c){id g=[[c alloc] init];if([g respondsToSelector:sel_registerName("impactOccurred")])
  objc_msgSend(g,sel_registerName("impactOccurred"));}}@catch(id e){}}
static BOOL ZLocked(void){@try{Class c=objc_getClass("SBLockScreenManager");
  id m=c?objc_msgSend((id)c,sel_registerName("sharedInstance")):nil;
  if(m&&[m respondsToSelector:sel_registerName("isUILocked")])
  return ((BOOL(*)(id,SEL))objc_msgSend)(m,sel_registerName("isUILocked"));}@catch(id e){}return NO;}

// ---- wallpaper catalogue (all procedural, original) ----
static const char *kTitles[7]={"ASTRONOMY","PHOTOS","EMOJI","WEATHER","KALEIDOSCOPE","COLOUR","ZTR"};
static const char *kNames[7]={"Earth","Photo Shuffle","Emoji","Weather","Kaleidoscope","Colour","ZTR Zeo"};
static id ZClockColor(void){switch(gColor){
  case 1:return ZC(0.2,0.82,0.4,1);case 2:return ZC(0.04,0.52,1,1);
  case 3:return ZC(1,0.8,0.25,1);case 4:return ZC(1,0.45,0.75,1);
  case 5:return ZC(1,0.35,0.3,1);case 6:return ZC(0.75,0.55,1,1);
  case 7:return ZC(0.1,0.1,0.12,1);default:return [UIColor whiteColor];}}
static id ZClockFont(CGFloat s){const char *n[8]={0,".SFUI-Semibold","NewYork-Bold","SFProDisplay-Heavy",
  "Menlo-Bold","AvenirNext-Heavy","Futura-Bold","Georgia-Bold"};
  if(gFont==0)return [UIFont systemFontOfSize:s weight:gWeight];
  if(gFont==4)return [UIFont monospacedDigitSystemFontOfSize:s weight:gWeight];
  id f=[UIFont fontWithName:[NSString stringWithUTF8String:n[gFont]] size:s];
  return f?f:[UIFont systemFontOfSize:s weight:gWeight];}

static UIWindow *gWin=nil; static UIView *gRoot=nil,*gCard[7],*gDot[7];
static UILabel *gTitle=nil,*gClock=nil,*gDate=nil,*gFocusLbl=nil;
static UIView *gSheet=nil,*gAddGrid=nil; static NSTimer *gTimer=nil;
static int gMode=0; // 0 carousel 1 customize 2 add
static void ZLayout(BOOL anim); static void ZClose(void); static void ZOpen(void);
static void ZRefreshCardText(void);

static UILabel *ZLbl(UIView*p,CGRect f,double s,double w,id col,int align){
  UILabel*l=[[UILabel alloc]initWithFrame:f];[l setTextColor:col];
  [l setFont:[UIFont systemFontOfSize:s weight:w]];[l setTextAlignment:align];
  [l setUserInteractionEnabled:NO];[p addSubview:l];return l;}
static UIView *ZRound(UIView*p,CGRect f,id col,double r){
  UIView*v=[[UIView alloc]initWithFrame:f];[v setBackgroundColor:col];
  [[v layer]setCornerRadius:r];[[v layer]setMasksToBounds:YES];[p addSubview:v];return v;}
static void ZGrad(UIView*p,CGRect f,id c1,id c2){
  Class gc=objc_getClass("CAGradientLayer");if(!gc)return;
  id g=objc_msgSend((id)gc,sel_registerName("layer"));[g setFrame:f];
  Class ac=objc_getClass("NSArray");
  id cols=objc_msgSend((id)ac,sel_registerName("arrayWithObjects:"),(id)[c1 CGColor],(id)[c2 CGColor],nil);
  objc_msgSend(g,sel_registerName("setColors:"),cols);
  ((void(*)(id,SEL,CGPoint))objc_msgSend)(g,sel_registerName("setStartPoint:"),CGPointMake(0,0));((void(*)(id,SEL,CGPoint))objc_msgSend)(g,sel_registerName("setEndPoint:"),CGPointMake(0.6,1));
  [[p layer]addSublayer:g];}
static void ZShape(UIView*p,UIBezierPath*path,id fill,id stroke,double lw){
  CAShapeLayer*s=[CAShapeLayer layer];[s setPath:[path CGPath]];
  [s setFillColor:fill?[fill CGColor]:[[UIColor clearColor]CGColor]];
  if(stroke){[s setStrokeColor:[stroke CGColor]];[s setLineWidth:lw];}
  [[p layer]addSublayer:s];}

// draw one wallpaper card content (procedural art per type + style)
static void ZDrawWall(UIView*card,int idx,CGFloat W,CGFloat H){
  int st=gStyle;
  if(idx==0){ // Astronomy Earth: space, earth limb, atmosphere glow, stars
    ZGrad(card,CGRectMake(0,0,W,H),ZC(0.01,0.02,0.08,1),ZC(0.02,0.1,0.28,1));
    for(int i=0;i<70;i++){double x=fmod(i*47.3,W),y=fmod(i*31.7,H*0.75);
      ZRound(card,CGRectMake(x,y,2,2),ZC(1,1,1,0.25+fmod(i*0.13,0.7)),1);}
    UIBezierPath*e=[UIBezierPath bezierPathWithOvalInRect:CGRectMake(-W*0.55,H*0.32,W*2.1,W*2.1)];
    ZShape(card,e,ZC(0.05,0.22,0.5,1),ZC(0.45,0.75,1,0.9),3);
    UIBezierPath*land=[UIBezierPath bezierPath];
    [land moveToPoint:CGPointMake(W*0.35,H*0.62)];
    [land addQuadCurveToPoint:CGPointMake(W*0.75,H*0.55) controlPoint:CGPointMake(W*0.55,H*0.48)];
    [land addQuadCurveToPoint:CGPointMake(W*0.9,H*0.85) controlPoint:CGPointMake(W*0.95,H*0.7)];
    [land addQuadCurveToPoint:CGPointMake(W*0.45,H*0.95) controlPoint:CGPointMake(W*0.6,H*0.92)];
    [land closePath];ZShape(card,land,ZC(0.16,0.38,0.24,0.95),nil,0);
    if(st>0)ZGrad(card,CGRectMake(0,0,W,H*0.4),ZC(1,0.6,0.25,0.18*st),ZC(0,0,0,0));
  }else if(idx==1){ // Photo shuffle: warm gradient hills + sun (abstract photo)
    ZGrad(card,CGRectMake(0,0,W,H),ZC(0.98,0.62,0.35,1),ZC(0.35,0.2,0.55,1));
    ZRound(card,CGRectMake(W*0.62,H*0.18,54,54),ZC(1,0.92,0.7,1),27);
    for(int i=0;i<3;i++){UIBezierPath*h=[UIBezierPath bezierPath];
      [h moveToPoint:CGPointMake(0,H*(0.62+i*0.12))];
      [h addQuadCurveToPoint:CGPointMake(W,H*(0.55+i*0.12)) controlPoint:CGPointMake(W*0.5,H*(0.42+i*0.12))];
      [h addLineToPoint:CGPointMake(W,H)];[h addLineToPoint:CGPointMake(0,H)];[h closePath];
      ZShape(card,h,ZC(0.12+i*0.05,0.2,0.3-i*0.05,0.85),nil,0);}
  }else if(idx==2){ // Emoji: grid of drawn faces
    ZGrad(card,CGRectMake(0,0,W,H),ZC(0.08,0.08,0.1,1),ZC(0.16,0.12,0.05,1));
    for(int r=0;r<9;r++)for(int c=0;c<5;c++){CGFloat x=14+c*(W-28)/5,y=90+r*(H-160)/9;
      ZRound(card,CGRectMake(x,y,34,34),ZC(1,0.82,0.25,1),17);
      ZRound(card,CGRectMake(x+9,y+12,4,6),ZC(0.15,0.1,0.05,1),2);
      ZRound(card,CGRectMake(x+21,y+12,4,6),ZC(0.15,0.1,0.05,1),2);
      UIBezierPath*m=[UIBezierPath bezierPath];
      [m addArcWithCenter:CGPointMake(x+17,y+19) radius:8 startAngle:0.3 endAngle:2.84 clockwise:YES];
      ZShape(card,m,nil,ZC(0.15,0.1,0.05,1),2.5);}
  }else if(idx==3){ // Weather: sky, sun, clouds, rain
    ZGrad(card,CGRectMake(0,0,W,H),ZC(0.15,0.45,0.95,1),ZC(0.55,0.8,1,1));
    ZRound(card,CGRectMake(W*0.66,H*0.14,60,60),ZC(1,0.85,0.3,1),30);
    for(int i=0;i<4;i++){CGFloat y=H*(0.3+i*0.14);
      ZRound(card,CGRectMake(W*0.12,y,W*0.55,34),ZC(1,1,1,0.9),17);
      ZRound(card,CGRectMake(W*0.3,y-18,W*0.4,36),ZC(1,1,1,0.95),18);}
    UILabel*t=ZLbl(card,CGRectMake(0,H*0.68,W,60),54,0.3,[UIColor whiteColor],1);
    [t setText:[NSString stringWithUTF8String:"24°"]];
  }else if(idx==4){ // Kaleidoscope: mirrored petals
    ZGrad(card,CGRectMake(0,0,W,H),ZC(0.05,0.02,0.14,1),ZC(0.2,0.05,0.35,1));
    for(int i=0;i<12;i++){double a=i*0.5236;CGFloat cx=W/2,cy=H/2;
      UIBezierPath*p=[UIBezierPath bezierPath];
      [p moveToPoint:CGPointMake(cx,cy)];
      [p addQuadCurveToPoint:CGPointMake(cx+cos(a)*W*0.48,cy+sin(a)*H*0.34)
        controlPoint:CGPointMake(cx+cos(a+0.26)*W*0.3,cy+sin(a+0.26)*H*0.2)];
      [p addQuadCurveToPoint:CGPointMake(cx,cy)
        controlPoint:CGPointMake(cx+cos(a-0.26)*W*0.3,cy+sin(a-0.26)*H*0.2)];
      ZShape(card,p,ZC(0.3+fmod(i*0.17,0.6),0.25,0.85-fmod(i*0.11,0.5),0.55),nil,0);}
  }else if(idx==5){ // Colour: soft blobs
    ZGrad(card,CGRectMake(0,0,W,H),ZC(0.1,0.12,0.3,1),ZC(0.05,0.05,0.12,1));
    double bx[5]={0.2,0.8,0.5,0.15,0.85},by[5]={0.25,0.2,0.55,0.8,0.85};
    id cols[5]={ZC(0.2,0.8,0.5,0.8),ZC(0.1,0.5,1,0.8),ZC(0.7,0.4,1,0.75),ZC(1,0.6,0.25,0.7),ZC(1,0.4,0.65,0.7)};
    for(int i=0;i<5;i++)ZRound(card,CGRectMake(W*bx[i]-70,H*by[i]-70,140,140),cols[i],70);
  }else{ // ZTR Zeo puck
    ZGrad(card,CGRectMake(0,0,W,H),ZC(0.04,0.09,0.08,1),ZC(0.02,0.04,0.05,1));
    CGFloat d=W*0.62;ZRound(card,CGRectMake((W-d)/2,H*0.34,d,d),ZC(0.62,0.68,0.65,1),d/2);
    ZRound(card,CGRectMake((W-d)/2+8,H*0.34+8,d-16,d-16),ZC(0.5,0.58,0.54,1),(d-16)/2);
    UILabel*z=ZLbl(card,CGRectMake(0,H*0.34+d*0.24,W,d*0.4),d*0.42,0.8,ZC(0.16,0.35,0.28,1),1);
    [z setText:[NSString stringWithUTF8String:"Z"]];
    UILabel*zo=ZLbl(card,CGRectMake(0,H*0.34+d*0.68,W,24),15,0.5,ZC(0.2,0.4,0.33,1),1);
    [zo setText:[NSString stringWithUTF8String:"zeo"]];
  }
  if(gDepth){ // depth: soft top shade so clock floats (photo depth feel)
    ZGrad(card,CGRectMake(0,0,W,H*0.34),ZC(0,0,0,0.28),ZC(0,0,0,0));}
}

@interface ZholdcusCtl : NSObject @end
@implementation ZholdcusCtl
- (void)onHold:(id)g{if([g state]==1&&gEnabled&&gBetaHold){ZHaptic();ZOpen();}}
- (void)onTapSide:(id)g{int t=(int)[[g view]tag];if(t!=gIndex){gIndex=t;ZSaveD("wallpaper",t);ZHaptic();ZLayout(YES);ZRefreshCardText();}}
- (void)onSwipeL:(id)g{if(gIndex<6){gIndex++;ZSaveD("wallpaper",gIndex);ZHaptic();ZLayout(YES);ZRefreshCardText();}}
- (void)onSwipeR:(id)g{if(gIndex>0){gIndex--;ZSaveD("wallpaper",gIndex);ZHaptic();ZLayout(YES);ZRefreshCardText();}}
- (void)onPan:(id)g{if([g state]==3){CGPoint v=[g velocityInView:gRoot];
  if(v.x<-250)[self onSwipeL:g];else if(v.x>250)[self onSwipeR:g];else if(v.y>500)ZClose();}}
- (void)onClose:(id)b{ZClose();}
- (void)onCustomize:(id)b{gMode=1;ZHaptic();ZLayout(YES);}
- (void)onAdd:(id)b{gMode=2;ZHaptic();ZLayout(YES);}
- (void)onDone:(id)b{gMode=0;ZHaptic();ZLayout(YES);ZRefreshCardText();}
- (void)onPickWall:(id)b{gIndex=(int)[b tag];ZSaveD("wallpaper",gIndex);gMode=0;ZHaptic();ZLayout(YES);ZRefreshCardText();}
- (void)onFont:(id)b{gFont=(int)[b tag]%8;ZSaveD("clockFont",gFont);ZHaptic();ZRefreshCardText();}
- (void)onColor:(id)b{gColor=(int)[b tag]%8;ZSaveD("clockColor",gColor);ZHaptic();ZRefreshCardText();}
- (void)onStyle:(id)b{gStyle=((int)[b tag]+1)%4;ZSaveD("wallStyle",gStyle);ZHaptic();
  // redraw centre card art
  UIView*c=gCard[gIndex];id subs=[c subviews];for(int i=(int)[subs count]-1;i>=0;i--)[[subs objectAtIndex:i]removeFromSuperview];
  CGRect f=[c frame];ZDrawWall(c,gIndex,f.size.width,f.size.height);ZRefreshCardText();}
- (void)onWidgets:(id)b{gWidgetSet=(gWidgetSet+1)%4;ZSaveD("widgetSet",gWidgetSet);ZHaptic();ZRefreshCardText();}
- (void)tick:(id)t{ZRefreshCardText();if(gAutoClose>0&&gWin){static double acc=0;acc+=5;
  if(acc>=gAutoClose){acc=0;ZClose();}}}
@end
static ZholdcusCtl *gCtl=nil;

static void ZRefreshCardText(void){
  if(!gWin)return;time_t now=time(0);struct tm*lt=localtime(&now);char buf[80];
  const char*days[7]={"Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"};
  const char*mons[12]={"January","February","March","April","May","June","July","August","September","October","November","December"};
  snprintf(buf,sizeof(buf),"%s, %s %d",days[lt->tm_wday],mons[lt->tm_mon],lt->tm_mday);
  [gDate setText:[NSString stringWithUTF8String:buf]];
  int hour=g24h?lt->tm_hour:(lt->tm_hour%12?lt->tm_hour%12:12);
  snprintf(buf,sizeof(buf),"%d:%02d",hour,lt->tm_min);
  [gClock setText:[NSString stringWithUTF8String:buf]];
  [gClock setFont:ZClockFont(gClockSize)];[gClock setTextColor:ZClockColor()];
  [gDate setTextColor:ZClockColor()];
  [gTitle setText:[NSString stringWithUTF8String:kTitles[gIndex]]];
  [gFocusLbl setHidden:!gFocus];
}
static UIButton *ZBtn(UIView*p,CGRect f,const char*t,SEL a,id bg,id fg,double r){
  Class bc=objc_getClass("UIButton");UIButton*b=objc_msgSend((id)bc,sel_registerName("buttonWithType:"),(NSInteger)0);[b setFrame:f];
  [b setTitle:[NSString stringWithUTF8String:t] forState:0];
  [b setTitleColor:fg forState:0];[[b titleLabel]setFont:[UIFont systemFontOfSize:17 weight:0.55]];
  [b setBackgroundColor:bg];[[b layer]setCornerRadius:r];[[b layer]setMasksToBounds:YES];
  [b addTarget:gCtl action:a forControlEvents:64];[p addSubview:b];return b;}

static void ZBuildSheet(CGRect scr){
  if(gSheet)[gSheet removeFromSuperview];
  gSheet=[[UIView alloc]initWithFrame:CGRectMake(12,scr.size.height-330,scr.size.width-24,318)];
  [gSheet setBackgroundColor:ZC(0.13,0.13,0.15,0.97)];
  [[gSheet layer]setCornerRadius:28];[[gSheet layer]setMasksToBounds:YES];
  [gRoot addSubview:gSheet];
  UILabel*h=ZLbl(gSheet,CGRectMake(20,14,scr.size.width-64,26),19,0.65,[UIColor whiteColor],0);
  [h setText:[NSString stringWithUTF8String:"Customize Lock Screen"]];
  ZBtn(gSheet,CGRectMake(scr.size.width-104,10,68,34),"Done",sel_registerName("onDone:"),
       ZC(0.04,0.52,1,1),[UIColor whiteColor],17);
  UILabel*f=ZLbl(gSheet,CGRectMake(20,52,200,20),13,0.5,ZC(1,1,1,0.55),0);
  [f setText:[NSString stringWithUTF8String:"CLOCK FONT"]];
  const char*fn[8]={"Aa","Aa","Aa","Aa","Aa","Aa","Aa","Aa"};
  for(int i=0;i<8;i++){UIButton*b=ZBtn(gSheet,CGRectMake(20+i*((scr.size.width-64)/8),76,(scr.size.width-64)/8-6,44),
    fn[i],sel_registerName("onFont:"),i==gFont?ZC(1,1,1,0.28):ZC(1,1,1,0.1),[UIColor whiteColor],12);
    [b setTag:i];int keep=gFont;gFont=i;[[b titleLabel]setFont:ZClockFont(20)];gFont=keep;}
  UILabel*c=ZLbl(gSheet,CGRectMake(20,132,200,20),13,0.5,ZC(1,1,1,0.55),0);
  [c setText:[NSString stringWithUTF8String:"CLOCK COLOUR"]];
  id cols[8]={[UIColor whiteColor],ZC(0.2,0.82,0.4,1),ZC(0.04,0.52,1,1),ZC(1,0.8,0.25,1),
    ZC(1,0.45,0.75,1),ZC(1,0.35,0.3,1),ZC(0.75,0.55,1,1),ZC(0.1,0.1,0.12,1)};
  for(int i=0;i<8;i++){UIButton*b=ZBtn(gSheet,CGRectMake(20+i*((scr.size.width-64)/8),156,34,34),
    "",sel_registerName("onColor:"),cols[i],[UIColor whiteColor],17);[b setTag:i];
    [[b layer]setBorderWidth:i==gColor?3:1];[[b layer]setBorderColor:[ZC(1,1,1,0.7)CGColor]];}
  const char*ws[4]={"Widgets: Battery + Date","Widgets: Weather","Widgets: Calendar","Widgets: Activity"};
  ZBtn(gSheet,CGRectMake(20,206,scr.size.width-64,46),ws[gWidgetSet],
       sel_registerName("onWidgets:"),ZC(1,1,1,0.12),[UIColor whiteColor],16);
  char sb[48];snprintf(sb,sizeof(sb),"Wallpaper Style: %d / 4  (tap to change)",gStyle+1);
  UIButton*st=ZBtn(gSheet,CGRectMake(20,262,scr.size.width-64,46),sb,
       sel_registerName("onStyle:"),ZC(1,1,1,0.12),[UIColor whiteColor],16);[st setTag:gStyle];
}
static void ZBuildAdd(CGRect scr){
  if(gAddGrid)[gAddGrid removeFromSuperview];
  gAddGrid=[[UIView alloc]initWithFrame:CGRectMake(12,scr.size.height-400,scr.size.width-24,388)];
  [gAddGrid setBackgroundColor:ZC(0.13,0.13,0.15,0.97)];
  [[gAddGrid layer]setCornerRadius:28];[[gAddGrid layer]setMasksToBounds:YES];
  [gRoot addSubview:gAddGrid];
  UILabel*h=ZLbl(gAddGrid,CGRectMake(20,14,scr.size.width-64,26),19,0.65,[UIColor whiteColor],0);
  [h setText:[NSString stringWithUTF8String:"Add New Wallpaper"]];
  ZBtn(gAddGrid,CGRectMake(scr.size.width-104,10,68,34),"Done",sel_registerName("onDone:"),
       ZC(0.04,0.52,1,1),[UIColor whiteColor],17);
  for(int i=0;i<7;i++){int col=i%3,row=i/3;CGFloat w=(scr.size.width-72)/3;
    UIView*cell=[[UIView alloc]initWithFrame:CGRectMake(20+col*(w+8),56+row*152,w,140)];
    [[cell layer]setCornerRadius:20];[[cell layer]setMasksToBounds:YES];
    [gAddGrid addSubview:cell];ZDrawWall(cell,i,w,140);
    UIButton*b=ZBtn(cell,CGRectMake(0,104,w,36),kNames[i],sel_registerName("onPickWall:"),
      ZC(0,0,0,0.45),[UIColor whiteColor],0);[b setTag:i];
    [[b titleLabel]setFont:[UIFont systemFontOfSize:13 weight:0.55]];}
}
static void ZLayout(BOOL anim){
  if(!gWin)return;CGRect scr=[[UIScreen mainScreen]bounds];
  CGFloat W=scr.size.width,H=scr.size.height;
  CGFloat cw=(W-72)*gCardScale,ch=H*0.68;
  (void)anim;
    for(int i=0;i<7;i++){int d=i-gIndex;CGFloat ad=d<0?-d:d;
      CGFloat x=(W-cw)/2+d*(cw+gPeek+18);
      CGFloat s=d==0?1:(ad==1?0.92:0.85);
      [gCard[i]setFrame:CGRectMake(x,H*0.13,cw,ch)];
      [gCard[i]setTransform:ZScale(s)];
      [gCard[i]setAlpha:ad>1?0:(d==0?1:0.75)];
      [gCard[i]setHidden:ad>1];
      [[gCard[i]layer]setCornerRadius:gRadius];
      [gDot[i]setBackgroundColor:i==gIndex?[UIColor whiteColor]:ZC(1,1,1,0.35)];
      [gDot[i]setFrame:CGRectMake(W/2-52+i*16,H*0.13+ch+18,i==gIndex?8:7,7)];}
    [gSheet setHidden:gMode!=1];[gAddGrid setHidden:gMode!=2];
}
static void ZClose(void){
  if(!gWin)return;UIWindow*w=gWin;gWin=nil;gRoot=nil;gMode=0;
  if(gTimer){[gTimer invalidate];gTimer=nil;}
  [w setAlpha:0];[w setHidden:YES];
}
static void ZOpenInner(void){
  if(gWin||!gEnabled)return;ZLoadPrefs();
  CGRect scr=[[UIScreen mainScreen]bounds];CGFloat W=scr.size.width,H=scr.size.height;
  if(!gCtl)gCtl=[[ZholdcusCtl alloc]init];
  gWin=[[UIWindow alloc]initWithFrame:scr];
  @try{id kw=[[UIApplication sharedApplication]keyWindow];
    if(kw)[gWin setWindowScene:[kw windowScene]];}@catch(id e){}
  [gWin setWindowLevel:2000.0];
  UIViewController*vc=[[UIViewController alloc]init];gRoot=[vc view];
  [gRoot setFrame:scr];[gWin setRootViewController:vc];
  if(gBlur){UIVisualEffectView*bl=[[UIVisualEffectView alloc]
      initWithEffect:[UIBlurEffect effectWithStyle:8]];
    [bl setFrame:scr];[gRoot addSubview:bl];}
  UIView*dim=[[UIView alloc]initWithFrame:scr];
  [dim setBackgroundColor:ZC(0,0,0,gDim)];[gRoot addSubview:dim];
  gTitle=ZLbl(gRoot,CGRectMake(0,44,W,30),21,0.7,[UIColor whiteColor],1);
  CGFloat cw=(W-72)*gCardScale,ch=H*0.68;
  for(int i=0;i<7;i++){
    gCard[i]=[[UIView alloc]initWithFrame:CGRectMake((W-cw)/2,H*0.13,cw,ch)];
    [[gCard[i]layer]setCornerRadius:gRadius];[[gCard[i]layer]setMasksToBounds:YES];
    [[gCard[i]layer]setShadowColor:[ZC(0,0,0,1)CGColor]];
    [[gCard[i]layer]setShadowOpacity:0.45];[[gCard[i]layer]setShadowRadius:24];
    [[gCard[i]layer]setShadowOffset:CGSizeMake(0,12)];
    [gCard[i]setTag:i];[gRoot addSubview:gCard[i]];
    ZDrawWall(gCard[i],i,cw,ch);
    UITapGestureRecognizer*tp=[[UITapGestureRecognizer alloc]initWithTarget:gCtl
      action:sel_registerName("onTapSide:")];[gCard[i]addGestureRecognizer:tp];
    gDot[i]=ZRound(gRoot,CGRectMake(0,0,7,7),ZC(1,1,1,0.35),3.5);
    [gDot[i]setHidden:!gDots];}
  // clock/date/focus/widgets live on centre card overlay (root-level, centred)
  UIView*ov=[[UIView alloc]initWithFrame:CGRectMake((W-cw)/2,H*0.13,cw,ch)];
  [ov setUserInteractionEnabled:NO];[gRoot addSubview:ov];
  gDate=ZLbl(ov,CGRectMake(0,34,cw,24),17,0.45,[UIColor whiteColor],1);
  gClock=ZLbl(ov,CGRectMake(0,56,cw,gClockSize+18),gClockSize,0.62,[UIColor whiteColor],1);
  if(gWidgets){const char*wt[4]={"Battery","Weather","Calendar","Activity"};
    const char*wv[4]={"--%","24° Sunny","Today","Rings"};
    UIDevice*dev=[UIDevice currentDevice];[dev setBatteryMonitoringEnabled:YES];
    float lvl=[dev batteryLevel];char bb[24];
    snprintf(bb,sizeof(bb),"%d%%",lvl>=0?(int)(lvl*100+0.5f):0);
    for(int i=0;i<2;i++){UIView*wc=ZRound(ov,CGRectMake(cw/2-118+i*124,56+gClockSize+30,112,54),
        ZC(0,0,0,0.32),18);
      UILabel*a=ZLbl(wc,CGRectMake(10,6,92,16),11,0.5,ZC(1,1,1,0.65),0);
      [a setText:[NSString stringWithUTF8String:i==0?wt[gWidgetSet]:"Focus"]];
      UILabel*b=ZLbl(wc,CGRectMake(10,22,92,24),17,0.6,[UIColor whiteColor],0);
      [b setText:[NSString stringWithUTF8String:i==0?(gWidgetSet==0?bb:wv[gWidgetSet]):"On"]];}}
  UIView*fp=ZRound(ov,CGRectMake(cw/2-52,ch-64,104,36),ZC(0,0,0,0.4),18);
  gFocusLbl=ZLbl(fp,CGRectMake(0,7,104,22),15,0.55,[UIColor whiteColor],1);
  [gFocusLbl setText:[NSString stringWithUTF8String:"Focus"]];
  for(int i=0;i<7;i++)[gRoot bringSubviewToFront:gDot[i]];
  CGFloat by=H*0.13+ch+44;
  ZBtn(gRoot,CGRectMake(W/2-118,by,168,52),"Customize",sel_registerName("onCustomize:"),
       ZC(0.22,0.22,0.24,0.95),[UIColor whiteColor],26);
  ZBtn(gRoot,CGRectMake(W/2+62,by,52,52),"+",sel_registerName("onAdd:"),
       ZC(0.04,0.52,1,1),[UIColor whiteColor],26);
  ZBtn(gRoot,CGRectMake(W-58,40,40,40),"✕",sel_registerName("onClose:"),
       ZC(1,1,1,0.18),[UIColor whiteColor],20);
  UILabel*hint=ZLbl(gRoot,CGRectMake(0,by+60,W,20),12,0.4,ZC(1,1,1,0.5),1);
  [hint setText:[NSString stringWithUTF8String:"Swipe to switch · tap Customize · ✕ or swipe down to exit"]];
  UISwipeGestureRecognizer*sl=[[UISwipeGestureRecognizer alloc]initWithTarget:gCtl
    action:sel_registerName("onSwipeL:")];[sl setDirection:2];[gRoot addGestureRecognizer:sl];
  UISwipeGestureRecognizer*sr=[[UISwipeGestureRecognizer alloc]initWithTarget:gCtl
    action:sel_registerName("onSwipeR:")];[sr setDirection:1];[gRoot addGestureRecognizer:sr];
  Class pc=objc_getClass("UIPanGestureRecognizer");
  id pan=[[pc alloc]initWithTarget:gCtl action:sel_registerName("onPan:")];
  [gRoot addGestureRecognizer:pan];
  ZBuildSheet(scr);ZBuildAdd(scr);
  gMode=0;[gWin setAlpha:1];[gWin setHidden:NO];[gRoot setTransform:ZScale(1)];
  ZLayout(NO);ZRefreshCardText();
  gTimer=[NSTimer scheduledTimerWithTimeInterval:5 target:gCtl
    selector:sel_registerName("tick:") userInfo:nil repeats:YES];
}
static void ZOpenMain(void*ctx){(void)ctx;@try{ZOpenInner();}@catch(id e){gWin=nil;}}
static void ZOpen(void){dispatch_after_f(dispatch_time(0,0),&_dispatch_main_q,0,ZOpenMain);}

// guarded CoverSheet hook: add long-press to lock screen view
static void (*origViewDidLoad)(id,SEL)=0;
static void zh_viewDidLoad(id self,SEL _cmd){
  if(origViewDidLoad)origViewDidLoad(self,_cmd);
  @try{if(!gCtl)gCtl=[[ZholdcusCtl alloc]init];
    id v=objc_msgSend(self,sel_registerName("view"));
    if(v&&[v tag]!=987654){[v setTag:987654];
      UILongPressGestureRecognizer*lp=[[UILongPressGestureRecognizer alloc]
        initWithTarget:gCtl action:sel_registerName("onHold:")];
      [lp setMinimumPressDuration:gHold];[v addGestureRecognizer:lp];}
  }@catch(id e){}
}
static void ZHook(void*ctx);
static void ZPrefsChanged(const void*c,void*o,CFStringRef n,const void*ob,const void*u){
  (void)c;(void)o;(void)n;(void)ob;(void)u;ZLoadPrefs();
  if(gBetaHold)dispatch_after_f(dispatch_time(0,0),&_dispatch_main_q,0,ZHook);
  if(ZPrefD("openPanel",0,0,1)>0.5){ZSaveD("openPanel",0);ZOpen();}}
// 1.0.1 SAFE: CoverSheet hook is BETA, OFF by default. 1.0.0 replaced
// viewDidLoad via class_getInstanceMethod, which can return an INHERITED
// method and mutate UIViewController itself -> SpringBoard Safe Mode,
// and the recognizer never attached to the real lock view. Now: only
// hook if betaHold is ON *and* the class defines its OWN viewDidLoad.
Method *class_copyMethodList(Class,unsigned int*); void free(void*);
SEL method_getName(Method);
static BOOL ZOwnsMethod(Class c,SEL sel){unsigned int n=0;Method*ms=class_copyMethodList(c,&n);
  BOOL found=NO;for(unsigned int i=0;i<n;i++)if(method_getName(ms[i])==sel)found=YES;
  if(ms)free(ms);return found;}
static BOOL gHooked=NO;
static void ZHook(void*ctx){(void)ctx;ZLoadPrefs();
  if(!gBetaHold||gHooked)return;
  const char*classes[3]={"SBDashBoardViewController","CSMainPageViewController","SBCoverSheetPrimarySlidingViewController"};
  for(int i=0;i<3;i++){Class c=objc_getClass(classes[i]);if(!c)continue;
    if(!ZOwnsMethod(c,sel_registerName("viewDidLoad")))continue;
    Method m=class_getInstanceMethod(c,sel_registerName("viewDidLoad"));
    if(m&&!origViewDidLoad){
      origViewDidLoad=(void(*)(id,SEL))method_getImplementation(m);
      method_setImplementation(m,(IMP)zh_viewDidLoad);
      gHooked=YES;break;}}
}
__attribute__((constructor))static void ZInit(void){
  ZLoadPrefs();
  CFStringRef n=ZStr("com.ztr.zholdcus/prefsChanged");
  CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),0,ZPrefsChanged,n,0,4);
  CFRelease(n);
  dispatch_after_f(dispatch_time(0,5000LL*1000000LL),&_dispatch_main_q,0,ZHook);
}
