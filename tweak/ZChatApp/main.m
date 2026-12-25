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
@interface NSObject { Class isa; } + (id)alloc; + (Class)class; - (id)init; - (BOOL)respondsToSelector:(SEL)s; @end
@interface NSString : NSObject + (id)stringWithUTF8String:(const char*)s; @end
@interface NSDictionary : NSObject @end
@interface NSURL : NSObject + (id)fileURLWithPath:(id)p; - (id)URLByDeletingLastPathComponent; @end
@interface NSURLRequest : NSObject @end
@interface NSBundle : NSObject + (id)mainBundle; - (id)pathForResource:(id)n ofType:(id)t; @end
@interface UIColor : NSObject + (id)blackColor; @end
@interface UIView : NSObject - (id)initWithFrame:(CGRect)f; @property CGRect frame; @property CGRect bounds; @property NSUInteger autoresizingMask; @property (nonatomic,strong) UIColor *backgroundColor; - (void)addSubview:(id)v; @end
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
@end

@interface ZChatDelegate : NSObject <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@property (nonatomic, strong) WKWebView *web;
@end

@implementation ZChatDelegate
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    UIViewController *vc = [[UIViewController alloc] init];
    vc.view.backgroundColor = [UIColor blackColor];

    WKWebViewConfiguration *cfg = [[WKWebViewConfiguration alloc] init];
    cfg.allowsInlineMediaPlayback = YES;
    cfg.mediaTypesRequiringUserActionForPlayback = 0; // WKAudiovisualMediaTypeNone
    if ([cfg.preferences respondsToSelector:@selector(setJavaScriptEnabled:)])
        cfg.preferences.javaScriptEnabled = YES;

    self.web = [[WKWebView alloc] initWithFrame:vc.view.bounds configuration:cfg];
    self.web.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.web.UIDelegate = self;
    self.web.navigationDelegate = self;
    [vc.view addSubview:self.web];

    NSString *path = [[NSBundle mainBundle] pathForResource:@"index" ofType:@"html"];
    if (path) {
        NSURL *url = [NSURL fileURLWithPath:path];
        [self.web loadFileURL:url allowingReadAccessToURL:[url URLByDeletingLastPathComponent]];
    }
    self.window.rootViewController = vc;
    [self.window makeKeyAndVisible];
    return YES;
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
