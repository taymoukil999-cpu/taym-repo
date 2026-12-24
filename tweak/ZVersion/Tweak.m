// ZVersion 1.0 — show iOS 27 in Settings by taym (ZTR)
// Injects ONLY into Settings (com.apple.Preferences), never SpringBoard,
// so there is no Safe Mode risk. Display only: the real iOS stays
// 15.8.8 and apps / App Store still see the real version.
// Swizzles UIDevice systemVersion + NSProcessInfo version APIs with
// crash guards; original implementations are preserved by exchange.

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#else
typedef signed char BOOL;
typedef long NSInteger;
typedef unsigned long NSUInteger;
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
#define NULL ((void *)0)
typedef struct objc_class *Class;
typedef struct objc_selector *SEL;
typedef struct objc_method *Method;
SEL sel_registerName(const char *str);
Class objc_getClass(const char *name);
Method class_getInstanceMethod(Class cls, SEL name);
void method_exchangeImplementations(Method m1, Method m2);
id objc_msgSend(id self, SEL op, ...);
int atoi(const char *);
char *strchr(const char *, int);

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
@end
@interface NSBundle : NSObject
+ (id)mainBundle;
- (id)bundleIdentifier;
@end
@interface UIDevice : NSObject
+ (id)currentDevice;
- (id)systemVersion;
@end
typedef struct { NSInteger majorVersion; NSInteger minorVersion; NSInteger patchVersion; } NSOperatingSystemVersion;
@interface NSProcessInfo : NSObject
+ (id)processInfo;
- (id)operatingSystemVersionString;
- (NSOperatingSystemVersion)operatingSystemVersion;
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
#define kCFStringEncodingUTF8 0x08000100U
static CFStringRef ZVStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences (live, domain com.ztr.zversion) ----
static BOOL pEnabled = YES;
static NSString *pVersion = nil; // default "27.0"
static NSString *pBuild = nil;   // default "" (only shown if non-empty)

static NSString *ZVPrefString(const char *key, const char *def) {
    NSString *r = [NSString stringWithUTF8String:def];
    @try {
        CFStringRef d = ZVStr("com.ztr.zversion"), k = ZVStr(key);
        CFTypeRef v = CFPreferencesCopyAppValue(k, d);
        if (v) {
            NSString *s = (__bridge NSString *)v;
            if ([s respondsToSelector:sel_registerName("length")] && [s length] > 0) r = s;
            else if ([s respondsToSelector:sel_registerName("length")]) r = [NSString stringWithUTF8String:""];
            CFRelease(v);
        }
        CFRelease(k); CFRelease(d);
    } @catch (id e) {}
    return r;
}
static void ZVLoadPrefs(void) {
    @try {
        CFStringRef d = ZVStr("com.ztr.zversion"), k = ZVStr("enabled");
        CFTypeRef v = CFPreferencesCopyAppValue(k, d);
        pEnabled = v ? [(__bridge NSNumber *)v boolValue] : YES;
        if (v) CFRelease(v);
        CFRelease(k); CFRelease(d);
    } @catch (id e) { pEnabled = YES; }
    pVersion = ZVPrefString("versionText", "27.0");
    if (!pVersion || [pVersion length] == 0) pVersion = [NSString stringWithUTF8String:"27.0"];
    pBuild = ZVPrefString("buildText", "");
    if (!pBuild) pBuild = [NSString stringWithUTF8String:""];
}
static void ZVPrefsChanged(const void *c, void *o, CFStringRef n, const void *obj, const void *info) {
    (void)c; (void)o; (void)n; (void)obj; (void)info;
    ZVLoadPrefs();
}

// ---- swizzled implementations (exchange: zv_ calls original) ----
@interface UIDevice (ZVersion)
- (id)zv_systemVersion;
@end
@implementation UIDevice (ZVersion)
- (id)zv_systemVersion {
    @try { if (pEnabled && pVersion) return pVersion; } @catch (id e) {}
    return [self zv_systemVersion]; // original after exchange
}
@end

@interface NSProcessInfo (ZVersion)
- (id)zv_operatingSystemVersionString;
- (NSOperatingSystemVersion)zv_operatingSystemVersion;
@end
@implementation NSProcessInfo (ZVersion)
- (id)zv_operatingSystemVersionString {
    @try {
        if (pEnabled && pVersion) {
            if (pBuild && [pBuild length] > 0)
                return [NSString stringWithFormat:[NSString stringWithUTF8String:"Version %@ (Build %@)"], pVersion, pBuild];
            return [NSString stringWithFormat:[NSString stringWithUTF8String:"Version %@"], pVersion];
        }
    } @catch (id e) {}
    return [self zv_operatingSystemVersionString];
}
- (NSOperatingSystemVersion)zv_operatingSystemVersion {
    @try {
        if (pEnabled && pVersion) {
            const char *s = [pVersion UTF8String];
            NSOperatingSystemVersion v;
            v.majorVersion = s ? atoi(s) : 27;
            const char *dot = s ? strchr(s, '.') : NULL;
            v.minorVersion = dot ? atoi(dot + 1) : 0;
            const char *dot2 = dot ? strchr(dot + 1, '.') : NULL;
            v.patchVersion = dot2 ? atoi(dot2 + 1) : 0;
            if (v.majorVersion > 0) return v;
        }
    } @catch (id e) {}
    return [self zv_operatingSystemVersion];
}
@end

static void ZVSwizzle(const char *clsName, const char *orig, const char *repl) {
    @try {
        Class cls = objc_getClass(clsName);
        if (!cls) return;
        Method m1 = class_getInstanceMethod(cls, sel_registerName(orig));
        Method m2 = class_getInstanceMethod(cls, sel_registerName(repl));
        if (m1 && m2) method_exchangeImplementations(m1, m2);
    } @catch (id e) {}
}

__attribute__((constructor)) static void ZVersionInit(void) {
    @try {
        // Extra safety: Settings app only, even if filter ever changes.
        NSString *bid = [[NSBundle mainBundle] bundleIdentifier];
        if (!bid || ![bid isEqualToString:[NSString stringWithUTF8String:"com.apple.Preferences"]]) return;
        ZVLoadPrefs();
        CFStringRef n = ZVStr("com.ztr.zversion/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZVPrefsChanged, n, 0, 4);
        CFRelease(n);
        ZVSwizzle("UIDevice", "systemVersion", "zv_systemVersion");
        ZVSwizzle("NSProcessInfo", "operatingSystemVersionString", "zv_operatingSystemVersionString");
        ZVSwizzle("NSProcessInfo", "operatingSystemVersion", "zv_operatingSystemVersion");
    } @catch (id e) {}
}
