// ZChat iOS app by taym / ZTR. Native arm64 shell (UIApplicationMain +
// WKWebView) around the bundled ZChat Real client (index.html). Accounts and
// messages are real and server-side: set the Server URL on the signup screen
// to your deployed ZChat backend (see zchat-real worker.js). No APNs push /
// CallKit: those need Apple developer signing, which a Sileo app cannot have.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
#else
typedef signed char BOOL; typedef long NSInteger; typedef unsigned long NSUInteger; typedef double CGFloat;
typedef struct { CGFloat x,y; } CGPoint; typedef struct { CGFloat width,height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
typedef struct objc_class *Class; typedef struct objc_selector *SEL;
SEL sel_registerName(const char*); Class objc_getClass(const char*);
@protocol UIApplicationDelegate @end
@interface NSObject { Class isa; } + (id)alloc; + (Class)class; - (id)init; - (BOOL)respondsToSelector:(SEL)s; - (void)performSelector:(SEL)s withObject:(id)o afterDelay:(double)d; @end
@interface NSString : NSObject + (id)stringWithUTF8String:(const char*)s; + (id)stringWithContentsOfFile:(id)p encoding:(NSUInteger)e error:(void*)err; @end
@interface NSDictionary : NSObject @end
@interface NSURL : NSObject + (id)fileURLWithPath:(id)p; - (id)URLByDeletingLastPathComponent; @end
@interface NSURLRequest : NSObject @end
@interface NSBundle : NSObject + (id)mainBundle; - (id)pathForResource:(id)n ofType:(id)t; - (id)bundlePath; @end
@interface UIColor : NSObject + (id)blackColor; + (id)whiteColor; + (id)greenColor; @end
@interface UIView : NSObject - (id)initWithFrame:(CGRect)f; @property CGRect frame; @property CGRect bounds; @property NSUInteger autoresizingMask; @property (nonatomic,strong) UIColor *backgroundColor; - (void)addSubview:(id)v; @end
@interface UILabel : UIView @property (nonatomic,strong) NSString *text; @property NSUInteger textAlignment; @property (nonatomic,strong) id textColor; @end
@interface UIScreen : NSObject + (UIScreen*)mainScreen; @property CGRect bounds; @end
@interface UIViewController : NSObject @property (nonatomic,strong) UIView *view; - (void)presentViewController:(id)vc animated:(BOOL)a completion:(id)c; @end
@interface UIWindow : UIView @property (nonatomic,strong) UIViewController *rootViewController; - (void)makeKeyAndVisible; @end
@interface UIApplication : NSObject @end
@interface UIAlertAction : NSObject + (id)actionWithTitle:(id)t style:(NSInteger)s handler:(id)h; @end
@interface UIAlertController : UIViewController + (id)alertControllerWithTitle:(id)t message:(id)m preferredStyle:(NSInteger)s; - (void)addAction:(id)a; @end
int UIApplicationMain(int,char**,id,id);
NSString *NSStringFromClass(Class);
enum { UIViewAutoresizingFlexibleWidth=2, UIViewAutoresizingFlexibleHeight=16, UIAlertControllerStyleAlert=1, UIAlertActionStyleDefault=0 };
#endif

@interface WKPreferences : NSObject
@property (nonatomic) BOOL javaScriptEnabled;
@end
@interface WKUserContentController : NSObject
- (void)addUserScript:(id)script;
@end
@interface WKUserScript : NSObject
- (instancetype)initWithSource:(NSString *)source injectionTime:(NSInteger)time forMainFrameOnly:(BOOL)mainFrameOnly;
@end
@interface WKWebViewConfiguration : NSObject
@property (nonatomic, strong) WKPreferences *preferences;
@property (nonatomic, strong) WKUserContentController *userContentController;
@property (nonatomic) BOOL allowsInlineMediaPlayback;
@property (nonatomic) NSUInteger mediaTypesRequiringUserActionForPlayback;
@end
@interface WKWebView : UIView
- (instancetype)initWithFrame:(CGRect)frame configuration:(WKWebViewConfiguration *)configuration;
@property (nonatomic, weak) id navigationDelegate;
@property (nonatomic, weak) id UIDelegate;
@property (nonatomic) BOOL allowsBackForwardNavigationGestures;
- (id)loadFileURL:(NSURL *)url allowingReadAccessToURL:(NSURL *)readAccessURL;
- (id)loadRequest:(NSURLRequest *)request;
- (id)loadHTMLString:(NSString *)string baseURL:(NSURL *)baseURL;
@end

@interface ZChatDelegate : NSObject <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@property (nonatomic, strong) WKWebView *web;
@end

@implementation ZChatDelegate
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
    // 1.0.1 launch fix: native window FIRST and visible, WKWebView only
    // after launch completes. If WebKit/container setup fails on a
    // jailbroken platform app, the app still opens and shows why instead
    // of dying on tap.
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    UIViewController *vc = [[UIViewController alloc] init];
    vc.view.frame = [UIScreen mainScreen].bounds;
    vc.view.backgroundColor = [UIColor blackColor];
    UILabel *label = [[UILabel alloc] initWithFrame:vc.view.bounds];
    label.text = @"ZChat loading...";
    label.textAlignment = 1; // NSTextAlignmentCenter
    label.textColor = [UIColor whiteColor];
    label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [vc.view addSubview:label];
    self.window.rootViewController = vc;
    [self.window makeKeyAndVisible];
    [self performSelector:@selector(loadWeb) withObject:nil afterDelay:0.25];
    return YES;
}
- (void)loadWeb {
    @try {
        UIViewController *vc = self.window.rootViewController;
        WKWebViewConfiguration *cfg = [[WKWebViewConfiguration alloc] init];
        cfg.allowsInlineMediaPlayback = YES;
        cfg.mediaTypesRequiringUserActionForPlayback = 0;
        self.web = [[WKWebView alloc] initWithFrame:vc.view.bounds configuration:cfg];
        self.web.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        self.web.UIDelegate = self;
        self.web.navigationDelegate = self;
        [vc.view addSubview:self.web];
        NSString *path = [[NSBundle mainBundle] pathForResource:@"index" ofType:@"html"];
        NSString *html = path ? [NSString stringWithContentsOfFile:path encoding:4 error:(void*)0] : nil; // NSUTF8StringEncoding
        if (html) {
            NSURL *base = [NSURL fileURLWithPath:[[NSBundle mainBundle] bundlePath]];
            [self.web loadHTMLString:html baseURL:base];
        } else {
            [self.web loadHTMLString:@"<body style='background:#0e1512;color:#fff;font-family:sans-serif;padding:24px'><h1>ZChat</h1><p>index.html missing from app bundle.</p></body>" baseURL:nil];
        }
    } @catch (id e) {
        UILabel *label = [[UILabel alloc] initWithFrame:self.window.rootViewController.view.bounds];
        label.text = @"ZChat opened, WebView failed. Remove/reinstall from Sileo.";
        label.textAlignment = 1;
        label.textColor = [UIColor whiteColor];
        [self.window.rootViewController.view addSubview:label];
    }
}
// JS alert() -> native alert, so call rings / errors are visible in-app.
- (void)webView:(WKWebView *)web runJavaScriptAlertPanelWithMessage:(NSString *)message
    initiatedByFrame:(id)frame completionHandler:(void (^)(void))completion {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:@"ZChat"
        message:message preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault
        handler:^(UIAlertAction *act) { completion(); }]];
    [self.window.rootViewController presentViewController:a animated:YES completion:nil];
}
// Camera/mic for QR scan + call preview: grant in-app (Info.plist usage strings still apply).
- (void)webView:(WKWebView *)web requestMediaCapturePermissionForOrigin:(id)origin
    initiatedByFrame:(id)frame type:(NSInteger)type
    decisionHandler:(void (^)(NSInteger))handler {
    handler(1); // WKPermissionDecisionGrant
}
@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([ZChatDelegate class]));
    }
}
