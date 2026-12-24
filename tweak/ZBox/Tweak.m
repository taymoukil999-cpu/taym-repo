// ZBox 1.0 — free original all-in-one customization by taym (ZTR).
// Inspired by the IDEA of ultimate-customization tweaks; original code,
// no copied code/assets, no DRM. 32 real toggles, ALL default OFF so
// installing changes nothing. SpringBoard only. Every hook is guarded:
// NSClassFromString + respondsToSelector + @try, original IMPs preserved
// by method exchange. If a private class differs on this iOS, that hook
// simply does not install (no crash, no fake effect claimed in Settings).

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
char *strchr(const char *, int);
int strcmp(const char *, const char *);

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
@end

@implementation NSObject (ZBox)
ZB_HIDE_HOOK(badge, pHideIconBadges)
ZB_HIDE_HOOK(dock, pHideDock)
ZB_HIDE_HOOK(pagedots, pHidePageDots)
ZB_HIDE_HOOK(folderbg, pHideFolderBackground)
ZB_HIDE_HOOK(foldertitle, pHideFolderTitle)
ZB_HIDE_HOOK(spotlight, pHideSpotlight)
ZB_HIDE_HOOK(homebar, pHideHomeBar)
ZB_HIDE_HOOK(lockshortcuts, pHideLockShortcuts)
ZB_HIDE_HOOK(locktime, pHideLockTime)
ZB_HIDE_HOOK(lockdate, pHideLockDate)
ZB_HIDE_HOOK(lockpagedots, pHideLockPageDots)
ZB_HIDE_HOOK(swipehint, pHideSwipeUpHint)
ZB_HIDE_HOOK(noolder, pHideNoOlder)
ZB_HIDE_HOOK(locknotifs, pHideLockNotifications)
ZB_HIDE_HOOK(lockbg, pHideLockBackground)
ZB_HIDE_HOOK(statusbar, pHideStatusBar)
ZB_HIDE_HOOK(statusbg, pHideStatusBarBackground)
ZB_HIDE_HOOK(batteryicon, pHideBatteryIcon)
ZB_HIDE_HOOK(signal, pHideSignalBars)
ZB_HIDE_HOOK(wifi, pHideWifiIcon)
ZB_HIDE_HOOK(switcherlabels, pHideSwitcherLabels)
ZB_HIDE_HOOK(ccbg, pHideCCBackground)
ZB_HIDE_HOOK(hud, pHideVolumeHUD)

// SBIconView layout: dock/home label hiding by icon location.
- (void)zb_iconlayout {
    [self zb_iconlayout];
    @try {
        if (!pEnabled || (!pHideDockLabels && !pHideHomeLabels)) return;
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
        if (!ZBOn(pHideDockBackground)) return;
        if ([self respondsToSelector:sel_registerName("setBackgroundAlpha:")])
            ((void (*)(id, SEL, double))objc_msgSend)(self, sel_registerName("setBackgroundAlpha:"), 0.0);
        else ZBAlpha(self, 0.0);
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
                if ((isPercent && pHideBatteryPercent) ||
                    (isTime && pHideStatusTime) ||
                    (!isPercent && !isTime && pHideCarrierText)) {
                    [self zb_setText:[NSString stringWithUTF8String:""]];
                    return;
                }
            }
        }
    } @catch (id e) {}
    [self zb_setText:t];
}
// CCUILabeledRoundButton title.
- (void)zb_setTitle:(id)t {
    if (ZBOn(pHideCCLabels)) t = [NSString stringWithUTF8String:""];
    [self zb_setTitle:t];
}
@end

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
    } @catch (id e) {}
}
