// ZBox 3.0 — free original all-in-one customization by taym (ZTR).
// Inspired by the IDEA of ultimate-customization tweaks; original code,
// no copied code/assets, no DRM. 32 hide toggles (all OFF) plus colors,
// sliders, custom text and actions — every default neutral/original, so
// installing changes nothing. SpringBoard only. Every hook is guarded:
// NSClassFromString + respondsToSelector + @try, original IMPs preserved
// by method exchange. If a private class differs on this iOS, that hook
// simply does not install (no crash, no fake effect claimed in Settings).

#if __has_include(<UIKit/UIKit.h>)
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#else
typedef signed char BOOL;
typedef double CGFloat;
typedef struct { CGFloat a, b, c, d, tx, ty; } CGAffineTransform;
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
Method class_getClassMethod(Class cls, SEL name);
void method_exchangeImplementations(Method m1, Method m2);
typedef void *IMP;
IMP method_getImplementation(Method m);
IMP method_setImplementation(Method m, IMP imp);
const char *object_getClassName(id obj);
id objc_msgSend(id self, SEL op, ...);
char *strchr(const char *, int);
char *strstr(const char *, const char *);
int strcmp(const char *, const char *);
unsigned long strlen(const char *);
char *strncpy(char *, const char *, unsigned long);

@interface NSObject { Class isa; }
+ (id)alloc;
- (id)init;
- (BOOL)respondsToSelector:(SEL)s;
@end
@interface NSString : NSObject
+ (id)stringWithUTF8String:(const char *)s;
- (const char *)UTF8String;
- (NSUInteger)length;
- (BOOL)isEqualToString:(id)s;
@end
@interface NSNumber : NSObject
- (BOOL)boolValue;
- (double)doubleValue;
- (long)longValue;
@end
@interface NSBundle : NSObject
+ (id)mainBundle;
- (id)bundleIdentifier;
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
static CFStringRef ZBStr(const char *s) { return CFStringCreateWithCString(0, s, kCFStringEncodingUTF8); }

// ---- preferences (domain com.ztr.zbox, all toggles default OFF) ----
static BOOL pEnabled = YES;
static BOOL pHideIconLabels, pHideDockLabels, pHideHomeLabels, pHideIconBadges;
static BOOL pHideDockBackground, pHideDock, pHidePageDots, pHideFolderBackground;
static BOOL pHideFolderTitle, pHideSpotlight, pDisableIconJiggle, pHideHomeBar;
static BOOL pHideLockShortcuts, pHideLockTime, pHideLockDate, pHideLockPageDots;
static BOOL pHideSwipeUpHint, pHideNoOlder, pHideLockNotifications, pHideLockBackground;
static BOOL pHideStatusBar, pHideStatusBarBackground, pHideBatteryIcon, pHideBatteryPercent;
static BOOL pHideStatusTime, pHideCarrierText, pHideSignalBars, pHideWifiIcon;
static BOOL pHideSwitcherLabels, pHideCCLabels, pHideCCBackground, pHideVolumeHUD;
// 2.0 non-hide customization (neutral defaults: 0=original, 1.0, empty text)
static long pLabelColor, pBadgeColor, pDockTintColor, pFolderTintColor, pStatusTextColor;
static double pLabelFontSize, pBadgeScale, pDockOpacity, pDockCornerRadius;
static double pFolderOpacity, pIconScale, pAnimationSpeed;
static char pCarrierText[64], pSwipeUpText[64], pLockGreeting[64];
static BOOL pAlwaysBatteryPercent, pDoubleTapStatusBarLock, pLowPowerAuto;
// 3.0 deeper customization (neutral defaults)
static long pLockClockColor, pLockDateColor, pNotifTintColor, pFolderTitleColor;
static long pPageDotColor, pHomeBarColor, pKeyboardTintColor, pCCModuleTintColor;
static double pFolderIconRadius, pDockHeightScale, pBadgeOffsetX, pBadgeOffsetY;
static double pLockClockSize, pLockDateSize, pNotifRadius, pNotifOpacity;
static double pShortcutsScale, pShortcutsOpacity, pStatusBarScale, pBatteryScale;
static double pSignalScale, pWifiScale, pStatusTimeSize, pCCModuleRadius;
static double pCCBgOpacity, pCCLabelSize, pCCButtonScale, pSwitcherCardRadius;
static double pSwitcherLabelSize, pSwitcherCardScale, pKeyboardKeyRadius;
static double pFolderTitleSize, pFolderBgRadius, pPageDotScale, pSpotlightRadius;
static double pSpotlightOpacity, pHomeBarScale, pHUDScale, pHUDRadius, pHUDOpacity;
static BOOL pLabelShadow, pDisableHaptics, pSpringyAnimations, pDisableParallax;

static BOOL ZBPref(const char *key, BOOL def) {
    BOOL r = def;
    @try {
        CFStringRef d = ZBStr("com.ztr.zbox"), k = ZBStr(key);
        CFTypeRef v = CFPreferencesCopyAppValue(k, d);
        if (v) { r = [(__bridge NSNumber *)v boolValue]; CFRelease(v); }
        CFRelease(k); CFRelease(d);
    } @catch (id e) {}
    return r;
}
static double ZBDoublePref(const char *key, double def) {
    double r = def;
    @try {
        CFStringRef d = ZBStr("com.ztr.zbox"), k = ZBStr(key);
        CFTypeRef v = CFPreferencesCopyAppValue(k, d);
        if (v) { r = [(__bridge NSNumber *)v doubleValue]; CFRelease(v); }
        CFRelease(k); CFRelease(d);
    } @catch (id e) {}
    return r;
}
static long ZBIntPref(const char *key, long def) {
    long r = def;
    @try {
        CFStringRef d = ZBStr("com.ztr.zbox"), k = ZBStr(key);
        CFTypeRef v = CFPreferencesCopyAppValue(k, d);
        if (v) { r = [(__bridge NSNumber *)v longValue]; CFRelease(v); }
        CFRelease(k); CFRelease(d);
    } @catch (id e) {}
    return r;
}
static void ZBTextPref(const char *key, char *buf, unsigned long size) {
    buf[0] = 0;
    @try {
        CFStringRef d = ZBStr("com.ztr.zbox"), k = ZBStr(key);
        CFTypeRef v = CFPreferencesCopyAppValue(k, d);
        if (v) {
            const char *u = [(__bridge NSString *)v UTF8String];
            if (u) { strncpy(buf, u, size - 1); buf[size - 1] = 0; }
            CFRelease(v);
        }
        CFRelease(k); CFRelease(d);
    } @catch (id e) {}
}
static double ZBClamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
static void ZBLoadPrefs(void) {
    pEnabled = ZBPref("enabled", YES);
    pHideIconLabels = ZBPref("hideIconLabels", NO);
    pHideDockLabels = ZBPref("hideDockLabels", NO);
    pHideHomeLabels = ZBPref("hideHomeLabels", NO);
    pHideIconBadges = ZBPref("hideIconBadges", NO);
    pHideDockBackground = ZBPref("hideDockBackground", NO);
    pHideDock = ZBPref("hideDock", NO);
    pHidePageDots = ZBPref("hidePageDots", NO);
    pHideFolderBackground = ZBPref("hideFolderBackground", NO);
    pHideFolderTitle = ZBPref("hideFolderTitle", NO);
    pHideSpotlight = ZBPref("hideSpotlight", NO);
    pDisableIconJiggle = ZBPref("disableIconJiggle", NO);
    pHideHomeBar = ZBPref("hideHomeBar", NO);
    pHideLockShortcuts = ZBPref("hideLockShortcuts", NO);
    pHideLockTime = ZBPref("hideLockTime", NO);
    pHideLockDate = ZBPref("hideLockDate", NO);
    pHideLockPageDots = ZBPref("hideLockPageDots", NO);
    pHideSwipeUpHint = ZBPref("hideSwipeUpHint", NO);
    pHideNoOlder = ZBPref("hideNoOlderNotifications", NO);
    pHideLockNotifications = ZBPref("hideLockNotifications", NO);
    pHideLockBackground = ZBPref("hideLockBackground", NO);
    pHideStatusBar = ZBPref("hideStatusBar", NO);
    pHideStatusBarBackground = ZBPref("hideStatusBarBackground", NO);
    pHideBatteryIcon = ZBPref("hideBatteryIcon", NO);
    pHideBatteryPercent = ZBPref("hideBatteryPercent", NO);
    pHideStatusTime = ZBPref("hideStatusTime", NO);
    pHideCarrierText = ZBPref("hideCarrierText", NO);
    pHideSignalBars = ZBPref("hideSignalBars", NO);
    pHideWifiIcon = ZBPref("hideWifiIcon", NO);
    pHideSwitcherLabels = ZBPref("hideSwitcherLabels", NO);
    pHideCCLabels = ZBPref("hideCCLabels", NO);
    pHideCCBackground = ZBPref("hideCCBackground", NO);
    pHideVolumeHUD = ZBPref("hideVolumeHUD", NO);
    pLabelColor = ZBIntPref("labelColor", 0);
    pBadgeColor = ZBIntPref("badgeColor", 0);
    pDockTintColor = ZBIntPref("dockTintColor", 0);
    pFolderTintColor = ZBIntPref("folderTintColor", 0);
    pStatusTextColor = ZBIntPref("statusTextColor", 0);
    pLabelFontSize = ZBClamp(ZBDoublePref("labelFontSize", 0), 0, 20);
    pBadgeScale = ZBClamp(ZBDoublePref("badgeScale", 1.0), 0.5, 2.0);
    pDockOpacity = ZBClamp(ZBDoublePref("dockOpacity", 1.0), 0, 1);
    pDockCornerRadius = ZBClamp(ZBDoublePref("dockCornerRadius", 0), 0, 40);
    pFolderOpacity = ZBClamp(ZBDoublePref("folderOpacity", 1.0), 0, 1);
    pIconScale = ZBClamp(ZBDoublePref("iconScale", 1.0), 0.7, 1.3);
    pAnimationSpeed = ZBClamp(ZBDoublePref("animationSpeed", 1.0), 0.25, 3.0);
    ZBTextPref("carrierText", pCarrierText, sizeof(pCarrierText));
    ZBTextPref("swipeUpText", pSwipeUpText, sizeof(pSwipeUpText));
    ZBTextPref("lockGreeting", pLockGreeting, sizeof(pLockGreeting));
    pAlwaysBatteryPercent = ZBPref("alwaysBatteryPercent", NO);
    pDoubleTapStatusBarLock = ZBPref("doubleTapStatusBarLock", NO);
    pLowPowerAuto = ZBPref("lowPowerAuto", NO);
    pLockClockColor = ZBIntPref("lockClockColor", 0);
    pLockDateColor = ZBIntPref("lockDateColor", 0);
    pNotifTintColor = ZBIntPref("notifTintColor", 0);
    pFolderTitleColor = ZBIntPref("folderTitleColor", 0);
    pPageDotColor = ZBIntPref("pageDotColor", 0);
    pHomeBarColor = ZBIntPref("homeBarColor", 0);
    pKeyboardTintColor = ZBIntPref("keyboardTintColor", 0);
    pCCModuleTintColor = ZBIntPref("ccModuleTintColor", 0);
    pFolderIconRadius = ZBClamp(ZBDoublePref("folderIconRadius", 0), 0, 30);
    pDockHeightScale = ZBClamp(ZBDoublePref("dockHeightScale", 1.0), 0.6, 1.6);
    pBadgeOffsetX = ZBClamp(ZBDoublePref("badgeOffsetX", 0), -20, 20);
    pBadgeOffsetY = ZBClamp(ZBDoublePref("badgeOffsetY", 0), -20, 20);
    pLockClockSize = ZBClamp(ZBDoublePref("lockClockSize", 0), 0, 120);
    pLockDateSize = ZBClamp(ZBDoublePref("lockDateSize", 0), 0, 40);
    pNotifRadius = ZBClamp(ZBDoublePref("notifRadius", 0), 0, 40);
    pNotifOpacity = ZBClamp(ZBDoublePref("notifOpacity", 1.0), 0.2, 1);
    pShortcutsScale = ZBClamp(ZBDoublePref("shortcutsScale", 1.0), 0.5, 1.8);
    pShortcutsOpacity = ZBClamp(ZBDoublePref("shortcutsOpacity", 1.0), 0, 1);
    pStatusBarScale = ZBClamp(ZBDoublePref("statusBarScale", 1.0), 0.7, 1.4);
    pBatteryScale = ZBClamp(ZBDoublePref("batteryScale", 1.0), 0.5, 2.0);
    pSignalScale = ZBClamp(ZBDoublePref("signalScale", 1.0), 0.5, 2.0);
    pWifiScale = ZBClamp(ZBDoublePref("wifiScale", 1.0), 0.5, 2.0);
    pStatusTimeSize = ZBClamp(ZBDoublePref("statusTimeSize", 0), 0, 24);
    pCCModuleRadius = ZBClamp(ZBDoublePref("ccModuleRadius", 0), 0, 40);
    pCCBgOpacity = ZBClamp(ZBDoublePref("ccBgOpacity", 1.0), 0, 1);
    pCCLabelSize = ZBClamp(ZBDoublePref("ccLabelSize", 0), 0, 24);
    pCCButtonScale = ZBClamp(ZBDoublePref("ccButtonScale", 1.0), 0.6, 1.6);
    pSwitcherCardRadius = ZBClamp(ZBDoublePref("switcherCardRadius", 0), 0, 50);
    pSwitcherLabelSize = ZBClamp(ZBDoublePref("switcherLabelSize", 0), 0, 28);
    pSwitcherCardScale = ZBClamp(ZBDoublePref("switcherCardScale", 1.0), 0.7, 1.2);
    pKeyboardKeyRadius = ZBClamp(ZBDoublePref("keyboardKeyRadius", 0), 0, 20);
    pFolderTitleSize = ZBClamp(ZBDoublePref("folderTitleSize", 0), 0, 36);
    pFolderBgRadius = ZBClamp(ZBDoublePref("folderBgRadius", 0), 0, 50);
    pPageDotScale = ZBClamp(ZBDoublePref("pageDotScale", 1.0), 0.5, 2.5);
    pSpotlightRadius = ZBClamp(ZBDoublePref("spotlightRadius", 0), 0, 30);
    pSpotlightOpacity = ZBClamp(ZBDoublePref("spotlightOpacity", 1.0), 0, 1);
    pHomeBarScale = ZBClamp(ZBDoublePref("homeBarScale", 1.0), 0.3, 2.0);
    pHUDScale = ZBClamp(ZBDoublePref("hudScale", 1.0), 0.5, 1.8);
    pHUDRadius = ZBClamp(ZBDoublePref("hudRadius", 0), 0, 40);
    pHUDOpacity = ZBClamp(ZBDoublePref("hudOpacity", 1.0), 0, 1);
    pLabelShadow = ZBPref("labelShadow", NO);
    pDisableHaptics = ZBPref("disableHaptics", NO);
    pSpringyAnimations = ZBPref("springyAnimations", NO);
    pDisableParallax = ZBPref("disableParallax", NO);
}
static void ZBPrefsChanged(const void *c, void *o, CFStringRef n, const void *obj, const void *info) {
    (void)c; (void)o; (void)n; (void)obj; (void)info;
    ZBLoadPrefs();
}
static BOOL ZBOn(BOOL toggle) { return pEnabled && toggle; }

// ---- generic helpers (msgSend only, no private headers) ----
static void ZBHide(id self) {
    @try { ((void (*)(id, SEL, BOOL))objc_msgSend)(self, sel_registerName("setHidden:"), YES); } @catch (id e) {}
}
static void ZBAlpha(id self, double a) {
    @try { ((void (*)(id, SEL, double))objc_msgSend)(self, sel_registerName("setAlpha:"), a); } @catch (id e) {}
}
// color index: 0 original(nil) 1 White 2 Black 3 Red 4 Green 5 Blue 6 Gold 7 Pink
static id ZBColor(long idx, double alpha) {
    if (!pEnabled || idx <= 0 || idx > 7) return nil;
    static const double rgb[8][3] = {{0,0,0},{1,1,1},{0,0,0},{1,0.23,0.19},
        {0.19,0.82,0.35},{0.04,0.52,1},{1,0.84,0},{1,0.41,0.71}};
    @try {
        Class c = objc_getClass("UIColor");
        if (!c) return nil;
        return ((id (*)(id, SEL, double, double, double, double))objc_msgSend)(
            (id)c, sel_registerName("colorWithRed:green:blue:alpha:"),
            rgb[idx][0], rgb[idx][1], rgb[idx][2], alpha);
    } @catch (id e) { return nil; }
}
static BOOL ZBClassHas(id obj, const char *sub) {
    @try { const char *n = object_getClassName(obj); return n && strstr(n, sub) != NULL; }
    @catch (id e) { return NO; }
}
static void ZBSet(id obj, const char *sel, id val) {
    @try {
        SEL s = sel_registerName(sel);
        if (val && [obj respondsToSelector:s])
            ((void (*)(id, SEL, id))objc_msgSend)(obj, s, val);
    } @catch (id e) {}
}
static void ZBScaleView(id view, double scale) {
    @try {
        CGAffineTransform tr; tr.a = scale; tr.b = 0; tr.c = 0; tr.d = scale; tr.tx = 0; tr.ty = 0;
        ((void (*)(id, SEL, CGAffineTransform))objc_msgSend)(view, sel_registerName("setTransform:"), tr);
    } @catch (id e) {}
}
static void ZBLayerRadius(id view, double r) {
    @try {
        if (r > 0 && [view respondsToSelector:sel_registerName("layer")]) {
            id layer = ((id (*)(id, SEL))objc_msgSend)(view, sel_registerName("layer"));
            ((void (*)(id, SEL, double))objc_msgSend)(layer, sel_registerName("setCornerRadius:"), r);
            ((void (*)(id, SEL, BOOL))objc_msgSend)(layer, sel_registerName("setMasksToBounds:"), YES);
        }
    } @catch (id e) {}
}
static void ZBFont(id view, double size, long color) {
    @try {
        if (size > 0) {
            Class f = objc_getClass("UIFont");
            id font = f ? ((id (*)(id, SEL, double))objc_msgSend)((id)f, sel_registerName("boldSystemFontOfSize:"), size) : nil;
            ZBSet(view, "setFont:", font);
        }
        if (color > 0) ZBSet(view, "setTextColor:", ZBColor(color, 1.0));
    } @catch (id e) {}
}
// Walk subviews applying one customization mode (depth-limited, guarded).
static int zbWalkMode; static BOOL zbWalkDone;
static void ZBWalk(id view, int depth) {
    if (!view || depth > 4) return;
    @try {
        if (zbWalkMode == 1 && ZBClassHas(view, "Label")) { // icon label color/font
            ZBSet(view, "setTextColor:", ZBColor(pLabelColor, 1.0));
            if (pLabelShadow && [view respondsToSelector:sel_registerName("layer")]) {
                id ly = ((id (*)(id, SEL))objc_msgSend)(view, sel_registerName("layer"));
                ZBSet(ly, "setShadowColor:", ZBColor(2, 1.0));
                ((void (*)(id, SEL, double))objc_msgSend)(ly, sel_registerName("setShadowOpacity:"), 0.8);
                ((void (*)(id, SEL, double))objc_msgSend)(ly, sel_registerName("setShadowRadius:"), 2.0);
            }
            if (pLabelFontSize > 0) {
                Class f = objc_getClass("UIFont");
                id font = f ? ((id (*)(id, SEL, double))objc_msgSend)(
                    (id)f, sel_registerName("systemFontOfSize:"), pLabelFontSize) : nil;
                ZBSet(view, "setFont:", font);
            }
        } else if (zbWalkMode == 2) { // badge color
            ZBSet(view, "setTintColor:", ZBColor(pBadgeColor, 1.0));
            if (ZBClassHas(view, "Badge") || ZBClassHas(view, "Background"))
                ZBSet(view, "setBackgroundColor:", ZBColor(pBadgeColor, 1.0));
        } else if (zbWalkMode == 3) { // dock tint/radius on background-ish views
            if (ZBClassHas(view, "Background") || ZBClassHas(view, "Blur") || ZBClassHas(view, "Material")) {
                ZBSet(view, "setBackgroundColor:", ZBColor(pDockTintColor, pDockOpacity));
                if (pDockCornerRadius > 0 && [view respondsToSelector:sel_registerName("layer")]) {
                    id layer = ((id (*)(id, SEL))objc_msgSend)(view, sel_registerName("layer"));
                    ((void (*)(id, SEL, double))objc_msgSend)(layer, sel_registerName("setCornerRadius:"), pDockCornerRadius);
                    ((void (*)(id, SEL, BOOL))objc_msgSend)(layer, sel_registerName("setMasksToBounds:"), YES);
                }
            }
        } else if (zbWalkMode == 4) { // folder tint
            ZBSet(view, "setBackgroundColor:", ZBColor(pFolderTintColor, pFolderOpacity));
        } else if (zbWalkMode == 7 && ZBClassHas(view, "Label")) {
            ZBFont(view, pLockClockSize, pLockClockColor);
        } else if (zbWalkMode == 8 && ZBClassHas(view, "Label")) {
            ZBFont(view, pLockDateSize, pLockDateColor);
        } else if (zbWalkMode == 9) { // notification bg
            if (ZBClassHas(view, "Background") || ZBClassHas(view, "Material") || ZBClassHas(view, "Blur")) {
                ZBLayerRadius(view, pNotifRadius);
                if (pNotifTintColor > 0) ZBSet(view, "setBackgroundColor:", ZBColor(pNotifTintColor, pNotifOpacity));
            }
        } else if (zbWalkMode == 10) { // CC module
            if (ZBClassHas(view, "Background") || ZBClassHas(view, "Material")) {
                ZBLayerRadius(view, pCCModuleRadius);
                if (pCCModuleTintColor > 0) ZBSet(view, "setBackgroundColor:", ZBColor(pCCModuleTintColor, 1.0));
            }
            if (ZBClassHas(view, "Label")) ZBFont(view, pCCLabelSize, 0);
        } else if (zbWalkMode == 11) { // switcher card
            if (ZBClassHas(view, "Snapshot") || ZBClassHas(view, "Content") || ZBClassHas(view, "Background"))
                ZBLayerRadius(view, pSwitcherCardRadius);
            if (ZBClassHas(view, "Label")) ZBFont(view, pSwitcherLabelSize, 0);
        } else if (zbWalkMode == 12) { // folder icon image radius
            if (ZBClassHas(view, "Image") || ZBClassHas(view, "Icon")) ZBLayerRadius(view, pFolderIconRadius);
        } else if (zbWalkMode == 13 && ZBClassHas(view, "Label")) {
            ZBFont(view, pFolderTitleSize, pFolderTitleColor);
        } else if (zbWalkMode == 14) { // spotlight search field
            if (ZBClassHas(view, "Search") || ZBClassHas(view, "TextField") || ZBClassHas(view, "Background")) {
                ZBLayerRadius(view, pSpotlightRadius);
                if (pSpotlightOpacity < 1.0) ZBAlpha(view, pSpotlightOpacity);
            }
        } else if ((zbWalkMode == 5 || zbWalkMode == 6) && !zbWalkDone &&
                   (ZBClassHas(view, "Label") || ZBClassHas(view, "Text"))) {
            const char *txt = (zbWalkMode == 5) ? pSwipeUpText : pLockGreeting;
            if (txt[0]) { ZBSet(view, "setText:", [NSString stringWithUTF8String:txt]); zbWalkDone = YES; }
        }
        if (![view respondsToSelector:sel_registerName("subviews")]) return;
        id subs = ((id (*)(id, SEL))objc_msgSend)(view, sel_registerName("subviews"));
        if (!subs) return;
        unsigned long n = ((unsigned long (*)(id, SEL))objc_msgSend)(subs, sel_registerName("count"));
        for (unsigned long i = 0; i < n && i < 40; i++) {
            id sub = ((id (*)(id, SEL, unsigned long))objc_msgSend)(subs, sel_registerName("objectAtIndex:"), i);
            ZBWalk(sub, depth + 1);
        }
    } @catch (id e) {}
}
static void ZBApplyWalk(id view, int mode) { zbWalkMode = mode; zbWalkDone = NO; ZBWalk(view, 0); }

// Each zb_ selector is unique. Exchange puts our IMP on the target class
// and the original IMP on NSObject's zb_ selector, so [self zb_x] inside
// our IMP calls the original implementation for that target class.
#define ZB_HIDE_HOOK(NAME, TOGGLE) \
    - (void)zb_##NAME { [self zb_##NAME]; if (ZBOn(TOGGLE)) ZBHide(self); }

@interface NSObject (ZBox)
- (void)zb_badge; - (void)zb_dock; - (void)zb_pagedots; - (void)zb_folderbg;
- (void)zb_foldertitle; - (void)zb_spotlight; - (void)zb_homebar;
- (void)zb_lockshortcuts; - (void)zb_locktime; - (void)zb_lockdate;
- (void)zb_lockpagedots; - (void)zb_swipehint; - (void)zb_noolder;
- (void)zb_locknotifs; - (void)zb_lockbg; - (void)zb_statusbar;
- (void)zb_statusbg; - (void)zb_batteryicon; - (void)zb_signal;
- (void)zb_wifi; - (void)zb_switcherlabels; - (void)zb_ccbg; - (void)zb_hud;
- (void)zb_iconlayout; - (void)zb_docklayout;
- (void)zb_setLabelHidden:(BOOL)h;
- (void)zb_setEditing:(BOOL)e;
- (void)zb_setText:(id)t;
- (void)zb_setTitle:(id)t;
- (void)zb_lockNow;
- (void)zb_notifcell; - (void)zb_ccmodule; - (void)zb_switchercard;
- (void)zb_foldericon; - (void)zb_keyview; - (void)zb_wallpaper;
- (void)zb_impact; - (void)zb_impactIntensity:(double)i;
@end

@implementation NSObject (ZBox)
ZB_HIDE_HOOK(dock, pHideDock)






ZB_HIDE_HOOK(lockpagedots, pHideLockPageDots)
ZB_HIDE_HOOK(noolder, pHideNoOlder)
ZB_HIDE_HOOK(locknotifs, pHideLockNotifications)
ZB_HIDE_HOOK(lockbg, pHideLockBackground)
ZB_HIDE_HOOK(statusbg, pHideStatusBarBackground)






- (void)zb_badge {
    [self zb_badge];
    if (!pEnabled) return;
    if (pHideIconBadges) { ZBHide(self); return; }
    if (pBadgeColor > 0) ZBApplyWalk(self, 2);
    if (pBadgeScale != 1.0 || pBadgeOffsetX != 0 || pBadgeOffsetY != 0) {
        @try { CGAffineTransform tr; tr.a=pBadgeScale; tr.b=0; tr.c=0; tr.d=pBadgeScale;
               tr.tx=pBadgeOffsetX; tr.ty=pBadgeOffsetY;
               ((void (*)(id, SEL, CGAffineTransform))objc_msgSend)(self, sel_registerName("setTransform:"), tr);
        } @catch (id e) {}
    }
}
- (void)zb_folderbg {
    [self zb_folderbg];
    if (!pEnabled) return;
    if (pHideFolderBackground) { ZBHide(self); return; }
    if (pFolderTintColor > 0) ZBApplyWalk(self, 4);
    if (pFolderOpacity < 1.0) ZBAlpha(self, pFolderOpacity);
    ZBLayerRadius(self, pFolderBgRadius);
}
- (void)zb_lockdate {
    [self zb_lockdate];
    if (!pEnabled) return;
    if (pHideLockDate) { ZBHide(self); return; }
    if (pLockGreeting[0]) ZBApplyWalk(self, 6);
    if (pLockDateSize > 0 || pLockDateColor > 0) ZBApplyWalk(self, 8);
}
- (void)zb_swipehint {
    [self zb_swipehint];
    if (!pEnabled) return;
    if (pHideSwipeUpHint) { ZBHide(self); return; }
    if (pSwipeUpText[0]) ZBApplyWalk(self, 5);
}
static id zbGestureStatusBar;
- (void)zb_statusbar {
    [self zb_statusbar];
    if (!pEnabled) return;
    if (pHideStatusBar) { ZBHide(self); return; }
    if (pStatusBarScale != 1.0) ZBScaleView(self, pStatusBarScale);
    @try {
        if (pDoubleTapStatusBarLock && zbGestureStatusBar != self) {
            Class g = objc_getClass("UITapGestureRecognizer");
            if (g) {
                id rec = ((id (*)(id, SEL))objc_msgSend)((id)g, sel_registerName("alloc"));
                rec = ((id (*)(id, SEL, id, SEL))objc_msgSend)(rec,
                    sel_registerName("initWithTarget:action:"), self, sel_registerName("zb_lockNow"));
                ((void (*)(id, SEL, unsigned long))objc_msgSend)(rec,
                    sel_registerName("setNumberOfTapsRequired:"), 2);
                ((void (*)(id, SEL, id))objc_msgSend)(self, sel_registerName("addGestureRecognizer:"), rec);
                zbGestureStatusBar = self;
            }
        }
    } @catch (id e) {}
}
- (void)zb_lockNow {
    if (!ZBOn(pDoubleTapStatusBarLock)) return;
    @try {
        Class ua = objc_getClass("SBUserAgent");
        id agent = ua ? ((id (*)(id, SEL))objc_msgSend)((id)ua, sel_registerName("sharedUserAgent")) : nil;
        if (agent && [agent respondsToSelector:sel_registerName("lockAndDimDevice")])
            ((void (*)(id, SEL))objc_msgSend)(agent, sel_registerName("lockAndDimDevice"));
    } @catch (id e) {}
}
static BOOL zbLowPowerTried;
- (void)zb_batteryicon {
    [self zb_batteryicon];
    if (!pEnabled) return;
    if (pHideBatteryIcon) { ZBHide(self); return; }
    if (pBatteryScale != 1.0) ZBScaleView(self, pBatteryScale);
    @try {
        if (pAlwaysBatteryPercent &&
            [self respondsToSelector:sel_registerName("setShowsPercentage:")])
            ((void (*)(id, SEL, BOOL))objc_msgSend)(self, sel_registerName("setShowsPercentage:"), YES);
        if (pLowPowerAuto) {
            Class dev = objc_getClass("UIDevice");
            id d = dev ? ((id (*)(id, SEL))objc_msgSend)((id)dev, sel_registerName("currentDevice")) : nil;
            if (d) {
                ((void (*)(id, SEL, BOOL))objc_msgSend)(d, sel_registerName("setBatteryMonitoringEnabled:"), YES);
                double lvl = ((double (*)(id, SEL))objc_msgSend)(d, sel_registerName("batteryLevel"));
                long state = ((long (*)(id, SEL))objc_msgSend)(d, sel_registerName("batteryState"));
                if (lvl > 0.25) zbLowPowerTried = NO;
                if (!zbLowPowerTried && lvl >= 0 && lvl <= 0.20 && state == 1) { // unplugged
                    zbLowPowerTried = YES;
                    Class saver = objc_getClass("CDBatterySaver");
                    id sv = saver ? ((id (*)(id, SEL))objc_msgSend)((id)saver, sel_registerName("sharedInstance")) : nil;
                    if (sv && [sv respondsToSelector:sel_registerName("setPowerMode:")])
                        ((void (*)(id, SEL, long))objc_msgSend)(sv, sel_registerName("setPowerMode:"), 1);
                }
            }
        }
    } @catch (id e) {}
}
// SBIconView layout: dock/home label hiding by icon location.
- (void)zb_iconlayout {
    [self zb_iconlayout];
    @try {
        if (!pEnabled) return;
        if (pLabelColor > 0 || pLabelFontSize > 0 || pLabelShadow) ZBApplyWalk(self, 1);
        if (pIconScale != 1.0) ZBScaleView(self, pIconScale);
        if (!pHideDockLabels && !pHideHomeLabels) return;
        BOOL inDock = NO;
        if ([self respondsToSelector:sel_registerName("iconLocation")]) {
            id loc = ((id (*)(id, SEL))objc_msgSend)(self, sel_registerName("iconLocation"));
            if (loc && [loc respondsToSelector:sel_registerName("UTF8String")]) {
                const char *s = [loc UTF8String];
                if (s && (strchr(s, 'D') && strcmp(s, "SBIconLocationDock") == 0)) inDock = YES;
            }
        }
        if ((inDock && pHideDockLabels) || (!inDock && pHideHomeLabels)) {
            if ([self respondsToSelector:sel_registerName("setLabelHidden:")])
                ((void (*)(id, SEL, BOOL))objc_msgSend)(self, sel_registerName("setLabelHidden:"), YES);
        }
    } @catch (id e) {}
}
// SBDockView layout: background alpha.
- (void)zb_docklayout {
    [self zb_docklayout];
    @try {
        if (ZBOn(pHideDock)) { ZBHide(self); return; }
        if (!pEnabled) return;
        if (pDockTintColor > 0 || pDockCornerRadius > 0) ZBApplyWalk(self, 3);
        if (pDockHeightScale != 1.0) ZBScaleView(self, pDockHeightScale);
        double alpha = pHideDockBackground ? 0.0 : pDockOpacity;
        if (alpha < 1.0) {
            if ([self respondsToSelector:sel_registerName("setBackgroundAlpha:")])
                ((void (*)(id, SEL, double))objc_msgSend)(self, sel_registerName("setBackgroundAlpha:"), alpha);
            else if (pHideDockBackground) ZBAlpha(self, 0.0);
        }
    } @catch (id e) {}
}
- (void)zb_setLabelHidden:(BOOL)h {
    if (ZBOn(pHideIconLabels)) h = YES;
    [self zb_setLabelHidden:h];
}
- (void)zb_setEditing:(BOOL)e {
    if (ZBOn(pDisableIconJiggle)) e = NO;
    [self zb_setEditing:e];
}
// _UIStatusBarStringView: percent / time / carrier by text shape.
- (void)zb_setText:(id)t {
    @try {
        if (pEnabled && t && [t respondsToSelector:sel_registerName("UTF8String")]) {
            const char *s = [t UTF8String];
            if (s) {
                BOOL isPercent = strchr(s, '%') != NULL;
                BOOL isTime = strchr(s, ':') != NULL;
                if ((isPercent && pHideBatteryPercent && !pAlwaysBatteryPercent) ||
                    (isTime && pHideStatusTime) ||
                    (!isPercent && !isTime && pHideCarrierText)) {
                    [self zb_setText:[NSString stringWithUTF8String:""]];
                    return;
                }
                if (!isPercent && !isTime && pCarrierText[0]) {
                    [self zb_setText:[NSString stringWithUTF8String:pCarrierText]];
                    ZBSet(self, "setTextColor:", ZBColor(pStatusTextColor, 1.0));
                    return;
                }
            }
        }
    } @catch (id e) {}
    [self zb_setText:t];
    if (pEnabled && pStatusTextColor > 0) ZBSet(self, "setTextColor:", ZBColor(pStatusTextColor, 1.0));
    @try { if (pEnabled && pStatusTimeSize > 0 && t && [t respondsToSelector:sel_registerName("UTF8String")]) {
        const char *s2 = [t UTF8String]; if (s2 && strchr(s2, ':')) ZBFont(self, pStatusTimeSize, 0);
    } } @catch (id e) {}
}
// CCUILabeledRoundButton title.
- (void)zb_setTitle:(id)t {
    if (ZBOn(pHideCCLabels)) t = [NSString stringWithUTF8String:""];
    [self zb_setTitle:t];
}
- (void)zb_lockshortcuts { [self zb_lockshortcuts]; if (!pEnabled) return;
    if (pHideLockShortcuts) { ZBHide(self); return; }
    if (pShortcutsScale != 1.0) ZBScaleView(self, pShortcutsScale);
    if (pShortcutsOpacity < 1.0) ZBAlpha(self, pShortcutsOpacity); }
- (void)zb_homebar { [self zb_homebar]; if (!pEnabled) return;
    if (pHideHomeBar) { ZBHide(self); return; }
    if (pHomeBarScale != 1.0) ZBScaleView(self, pHomeBarScale);
    if (pHomeBarColor > 0) ZBSet(self, "setBackgroundColor:", ZBColor(pHomeBarColor, 1.0)); }
- (void)zb_pagedots { [self zb_pagedots]; if (!pEnabled) return;
    if (pHidePageDots) { ZBHide(self); return; }
    if (pPageDotScale != 1.0) ZBScaleView(self, pPageDotScale);
    if (pPageDotColor > 0) { ZBSet(self, "setPageIndicatorTintColor:", ZBColor(pPageDotColor, 0.4));
        ZBSet(self, "setCurrentPageIndicatorTintColor:", ZBColor(pPageDotColor, 1.0)); } }
- (void)zb_spotlight { [self zb_spotlight]; if (!pEnabled) return;
    if (pHideSpotlight) { ZBHide(self); return; }
    if (pSpotlightRadius > 0 || pSpotlightOpacity < 1.0) ZBApplyWalk(self, 14); }
- (void)zb_foldertitle { [self zb_foldertitle]; if (!pEnabled) return;
    if (pHideFolderTitle) { ZBHide(self); return; }
    ZBFont(self, pFolderTitleSize, pFolderTitleColor);
    if (pFolderTitleSize > 0 || pFolderTitleColor > 0) ZBApplyWalk(self, 13); }
- (void)zb_locktime { [self zb_locktime]; if (!pEnabled) return;
    if (pHideLockTime) { ZBHide(self); return; }
    if (pLockClockSize > 0 || pLockClockColor > 0) ZBApplyWalk(self, 7); }
- (void)zb_signal { [self zb_signal]; if (!pEnabled) return;
    if (pHideSignalBars) { ZBHide(self); return; }
    if (pSignalScale != 1.0) ZBScaleView(self, pSignalScale); }
- (void)zb_wifi { [self zb_wifi]; if (!pEnabled) return;
    if (pHideWifiIcon) { ZBHide(self); return; }
    if (pWifiScale != 1.0) ZBScaleView(self, pWifiScale); }
- (void)zb_switcherlabels { [self zb_switcherlabels]; if (!pEnabled) return;
    if (pHideSwitcherLabels) { ZBHide(self); return; }
    if (pSwitcherLabelSize > 0) ZBApplyWalk(self, 11); }
- (void)zb_ccbg { [self zb_ccbg]; if (!pEnabled) return;
    if (pHideCCBackground) { ZBHide(self); return; }
    if (pCCBgOpacity < 1.0) ZBAlpha(self, pCCBgOpacity); }
- (void)zb_hud { [self zb_hud]; if (!pEnabled) return;
    if (pHideVolumeHUD) { ZBHide(self); return; }
    if (pHUDScale != 1.0) ZBScaleView(self, pHUDScale);
    ZBLayerRadius(self, pHUDRadius);
    if (pHUDOpacity < 1.0) ZBAlpha(self, pHUDOpacity); }
- (void)zb_notifcell { [self zb_notifcell]; if (!pEnabled) return;
    ZBLayerRadius(self, pNotifRadius);
    if (pNotifRadius > 0 || pNotifTintColor > 0) ZBApplyWalk(self, 9);
    if (pNotifOpacity < 1.0) ZBAlpha(self, pNotifOpacity); }
- (void)zb_ccmodule { [self zb_ccmodule]; if (!pEnabled) return;
    ZBLayerRadius(self, pCCModuleRadius);
    if (pCCModuleRadius > 0 || pCCModuleTintColor > 0 || pCCLabelSize > 0) ZBApplyWalk(self, 10);
    if (pCCButtonScale != 1.0) ZBScaleView(self, pCCButtonScale); }
- (void)zb_switchercard { [self zb_switchercard]; if (!pEnabled) return;
    ZBLayerRadius(self, pSwitcherCardRadius);
    if (pSwitcherCardRadius > 0 || pSwitcherLabelSize > 0) ZBApplyWalk(self, 11);
    if (pSwitcherCardScale != 1.0) ZBScaleView(self, pSwitcherCardScale); }
- (void)zb_foldericon { [self zb_foldericon]; if (!pEnabled) return;
    ZBLayerRadius(self, pFolderIconRadius);
    if (pFolderIconRadius > 0) ZBApplyWalk(self, 12); }
- (void)zb_keyview { [self zb_keyview]; if (!pEnabled) return;
    ZBLayerRadius(self, pKeyboardKeyRadius);
    if (pKeyboardTintColor > 0) ZBSet(self, "setBackgroundColor:", ZBColor(pKeyboardTintColor, 1.0)); }
- (void)zb_wallpaper { [self zb_wallpaper];
    @try { if (ZBOn(pDisableParallax)) {
        if ([self respondsToSelector:sel_registerName("setParallaxFactor:")])
            ((void (*)(id, SEL, double))objc_msgSend)(self, sel_registerName("setParallaxFactor:"), 0.0);
        if ([self respondsToSelector:sel_registerName("setMotionEnabled:")])
            ((void (*)(id, SEL, BOOL))objc_msgSend)(self, sel_registerName("setMotionEnabled:"), NO);
    } } @catch (id e) {} }
- (void)zb_impact { if (ZBOn(pDisableHaptics)) return; [self zb_impact]; }
- (void)zb_impactIntensity:(double)i { if (ZBOn(pDisableHaptics)) return; [self zb_impactIntensity:i]; }

@end

// Animation speed: scale UIView animation durations (default 1.0 = untouched).
typedef void (*ZBAnim2IMP)(id, SEL, double, id);
typedef void (*ZBAnim5IMP)(id, SEL, double, double, unsigned long, id, id);
static ZBAnim2IMP zbOrigAnim2;
static ZBAnim5IMP zbOrigAnim5;
static double ZBDuration(double d) {
    return (pEnabled && pAnimationSpeed > 0 && pAnimationSpeed != 1.0) ? d / pAnimationSpeed : d;
}
static void ZBAnim2(id self, SEL cmd, double d, id anim) {
    if (zbOrigAnim2) zbOrigAnim2(self, cmd, ZBDuration(d), anim);
}
static void ZBAnim5(id self, SEL cmd, double d, double delay, unsigned long opts, id anim, id done) {
    if (zbOrigAnim5) zbOrigAnim5(self, cmd, ZBDuration(d), delay, opts, anim, done);
}
typedef void (*ZBSpringIMP)(id, SEL, double, double, double, double, unsigned long, id, id);
static ZBSpringIMP zbOrigSpring;
static void ZBSpring(id self, SEL cmd, double d, double delay, double damp, double vel, unsigned long opts, id anim, id done) {
    if (pEnabled && pSpringyAnimations) { damp = 0.55; vel = 0.9; }
    if (zbOrigSpring) zbOrigSpring(self, cmd, ZBDuration(d), delay, damp, vel, opts, anim, done);
}
static void ZBInstallAnimationSpeed(void) {
    @try {
        Class v = objc_getClass("UIView");
        if (!v) return;
        Method m2 = class_getClassMethod(v, sel_registerName("animateWithDuration:animations:"));
        if (m2) { zbOrigAnim2 = (ZBAnim2IMP)method_getImplementation(m2);
                  method_setImplementation(m2, (IMP)ZBAnim2); }
        Method m5 = class_getClassMethod(v, sel_registerName("animateWithDuration:delay:options:animations:completion:"));
        if (m5) { zbOrigAnim5 = (ZBAnim5IMP)method_getImplementation(m5);
                  method_setImplementation(m5, (IMP)ZBAnim5); }
        Method ms = class_getClassMethod(v, sel_registerName("animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:"));
        if (ms) { zbOrigSpring = (ZBSpringIMP)method_getImplementation(ms);
                  method_setImplementation(ms, (IMP)ZBSpring); }
    } @catch (id e) {}
}
static void ZBHook(const char *clsName, const char *orig, const char *repl) {
    @try {
        Class cls = objc_getClass(clsName);
        if (!cls) return;
        Method m1 = class_getInstanceMethod(cls, sel_registerName(orig));
        Method m2 = class_getInstanceMethod(objc_getClass("NSObject"), sel_registerName(repl));
        if (m1 && m2) method_exchangeImplementations(m1, m2);
    } @catch (id e) {}
}
#define ZB_LAYOUT(CLS, NAME) ZBHook(CLS, "layoutSubviews", "zb_" NAME)

__attribute__((constructor)) static void ZBoxInit(void) {
    @try {
        NSString *bid = [[NSBundle mainBundle] bundleIdentifier];
        if (!bid || ![bid isEqualToString:[NSString stringWithUTF8String:"com.apple.springboard"]]) return;
        ZBLoadPrefs();
        CFStringRef n = ZBStr("com.ztr.zbox/prefsChanged");
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), 0, ZBPrefsChanged, n, 0, 4);
        CFRelease(n);
        // SpringBoard
        ZBHook("SBIconView", "setLabelHidden:", "zb_setLabelHidden:");
        ZBHook("SBIconView", "setEditing:", "zb_setEditing:");
        ZB_LAYOUT("SBIconView", "iconlayout");
        ZB_LAYOUT("SBIconBadgeView", "badge");
        ZB_LAYOUT("SBDockView", "docklayout");
        // hideDock handled inside zb_docklayout (one layout hook per class).
        ZB_LAYOUT("SBIconListPageControl", "pagedots");
        ZB_LAYOUT("SBFolderBackgroundView", "folderbg");
        ZB_LAYOUT("SBFolderTitleTextField", "foldertitle");
        ZB_LAYOUT("SBSearchScrollView", "spotlight");
        ZB_LAYOUT("_UIHomeAffordanceView", "homebar");
        // Lock Screen
        ZB_LAYOUT("CSQuickActionsView", "lockshortcuts");
        ZB_LAYOUT("CSProminentTimeView", "locktime");
        ZB_LAYOUT("SBFLockScreenDateView", "lockdate");
        ZB_LAYOUT("CSPageControl", "lockpagedots");
        ZB_LAYOUT("CSTeachableMomentsContainerView", "swipehint");
        ZB_LAYOUT("NCNotificationListSectionRevealHintView", "noolder");
        ZB_LAYOUT("NCNotificationListView", "locknotifs");
        ZB_LAYOUT("CSBackgroundView", "lockbg");
        // Status Bar
        ZB_LAYOUT("_UIStatusBar", "statusbar");
        ZB_LAYOUT("_UIStatusBarBackgroundView", "statusbg");
        ZB_LAYOUT("_UIBatteryView", "batteryicon");
        ZB_LAYOUT("_UIStatusBarCellularSignalView", "signal");
        ZB_LAYOUT("_UIStatusBarWifiSignalView", "wifi");
        ZBHook("_UIStatusBarStringView", "setText:", "zb_setText:");
        // Switcher / Control Center / HUD
        ZB_LAYOUT("SBFluidSwitcherItemContainerHeaderView", "switcherlabels");
        ZB_LAYOUT("CCUIOverlayBackgroundView", "ccbg");
        ZBHook("CCUILabeledRoundButton", "setTitle:", "zb_setTitle:");
        ZB_LAYOUT("SBHUDView", "hud");
        // 3.0 deeper
        ZB_LAYOUT("NCNotificationListCell", "notifcell");
        ZB_LAYOUT("CCUIButtonModuleView", "ccmodule");
        ZB_LAYOUT("SBFluidSwitcherItemContainerView", "switchercard");
        ZB_LAYOUT("SBFolderIconView", "foldericon");
        ZB_LAYOUT("UIKBKeyView", "keyview");
        ZB_LAYOUT("SBWallpaperView", "wallpaper");
        ZBHook("UIImpactFeedbackGenerator", "impactOccurred", "zb_impact");
        ZBHook("UIImpactFeedbackGenerator", "impactOccurredWithIntensity:", "zb_impactIntensity:");
        ZBInstallAnimationSpeed();
    } @catch (id e) {}
}
