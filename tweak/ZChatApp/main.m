
// ZChat 1.4.0 notifications/calls + fast WhatsApp animations: 2s foreground polling,
// UNUserNotificationCenter local notifications (new message + incoming call, incl. brief
// ~30s background grace via background task), call re-alert ring, icon/tab badge count.
// Honest: NO APNs/CallKit - fully closed app gets nothing until reopened. Animations are
// transform/alpha-only springs (compositor, no layout), Reduce-Motion aware, last-bubble
// pop only, so a 6s Plus holds 60fps. 1.3.0 WhatsApp-like: green header, visible labeled tabs, beige chat,
// green bubbles, light animations, synthesized ringtone/ringback (original tones,
// no copyrighted audio). 1.2.0 GOD NATIVE: SF Symbol tabs, native QR image+share, pull-refresh,
// search filter, haptics, dark-mode system colors, avatar cells, reactions tap,
// richer Calls/You. 1.1.0: keyboard-safe composer (Send moves above keyboard, tab bar
// hidden while typing), ~3s live polling (chats/messages/incoming signal),
// real voice/video via on-demand WKWebView WebRTC call screen (WebKit dlopen'd
// only on Call/Accept, never at launch). 1.0.9 QR/tab crash fix: deferred tab handling, distinct QR/Calls/You screens,
// retained statics (no dangling autoreleased JSON), bounds/type guards. 1.0.8 REAL NATIVE: UINavigationBar + UITabBar + UITableView
// (cell reuse), async network, file persistence, no animations. 1.0.7: no animations, opaque bars, coalesced
// prefs writes, JSON off main thread, capped rows, no re-render if unchanged. 1.0.5 base: NO UIViewController subclass at all (fake-header subclass
// layout corrupted UIKit), plain UIViewController + delegate actions,
// minimal hello screen first, no ARC, copied async blocks. Native UIKit
// screens (auth, chats, room, tab bar) so launch cannot go black in
// WebKit. Classes resolved at runtime; only UIApplicationMain linked.
typedef signed char BOOL; typedef long NSInteger; typedef unsigned long NSUInteger; typedef double CGFloat;
typedef struct { CGFloat x,y; } CGPoint; typedef struct { CGFloat width,height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
typedef struct objc_class *Class; typedef struct objc_selector *SEL;
SEL sel_registerName(const char*); Class objc_getClass(const char*);
id objc_msgSend(id, SEL, ...);
struct objc_super { id receiver; Class super_class; };
id objc_msgSendSuper2(struct objc_super*, SEL, ...);
int UIApplicationMain(int,char**,id,id);
void *_Block_copy(const void*);
void *dlopen(const char*,int); double sin(double); // WebKit loaded on demand for calls only
@protocol UIApplicationDelegate @end
@interface NSObject { Class isa; } + (id)alloc; + (Class)class; - (id)init; @end
@interface UIViewController : NSObject @end
static SEL S(const char*n){return sel_registerName(n);}
static id C(const char*n){return (id)objc_getClass(n);}
static id M(id o,const char*n){return ((id(*)(id,SEL))objc_msgSend)(o,S(n));}
static id M1(id o,const char*n,id a){return ((id(*)(id,SEL,id))objc_msgSend)(o,S(n),a);}
static id NS(const char*s){return ((id(*)(id,SEL,const char*))objc_msgSend)(C("NSString"),S("stringWithUTF8String:"),s);}
static CGRect R(CGFloat x,CGFloat y,CGFloat w,CGFloat h){CGRect r={{x,y},{w,h}};return r;}
static id NEW(const char*cls,CGRect f){id o=M(C(cls),"alloc");return ((id(*)(id,SEL,CGRect))objc_msgSend)(o,S("initWithFrame:"),f);}
static void SET(id o,const char*n,id v){((void(*)(id,SEL,id))objc_msgSend)(o,S(n),v);}
static void SETI(id o,const char*n,NSInteger v){((void(*)(id,SEL,NSInteger))objc_msgSend)(o,S(n),v);}
static void SETB(id o,const char*n,BOOL v){((void(*)(id,SEL,BOOL))objc_msgSend)(o,S(n),v);}
static void SETF(id o,const char*n,CGFloat v){((void(*)(id,SEL,CGFloat))objc_msgSend)(o,S(n),v);}
static id COLOR(CGFloat r,CGFloat g,CGFloat b,CGFloat a){return ((id(*)(id,SEL,CGFloat,CGFloat,CGFloat,CGFloat))objc_msgSend)(C("UIColor"),S("colorWithRed:green:blue:alpha:"),r,g,b,a);}
static id FONT(CGFloat s,BOOL bold){return ((id(*)(id,SEL,CGFloat))objc_msgSend)(C("UIFont"),S(bold?"boldSystemFontOfSize:":"systemFontOfSize:"),s);}
static id SYSCOLOR(const char*n,CGFloat r,CGFloat g,CGFloat b){ id c=C("UIColor");
 if(((BOOL(*)(id,SEL,SEL))objc_msgSend)(c,S("respondsToSelector:"),S(n)))return M(c,n);
 return COLOR(r,g,b,1); }
static id KEEP(id o);
static id _cBG,_cLabel,_cSec,_cCard,_cGreen,_cAccent,_cWaBg,_cBubble;
static id BG(void){if(!_cBG)_cBG=KEEP(SYSCOLOR("systemBackgroundColor",.95,.95,.97));return _cBG;}
static id LABELC(void){if(!_cLabel)_cLabel=KEEP(SYSCOLOR("labelColor",0,0,0));return _cLabel;}
static id SECC(void){if(!_cSec)_cSec=KEEP(SYSCOLOR("secondaryLabelColor",.5,.5,.55));return _cSec;}
static id CARD(void){if(!_cCard)_cCard=KEEP(SYSCOLOR("secondarySystemBackgroundColor",1,1,1));return _cCard;}
static id WAGREEN(void){if(!_cGreen)_cGreen=KEEP(COLOR(.03,.49,.31,1));return _cGreen;} // WhatsApp header
static id WAACCENT(void){if(!_cAccent)_cAccent=KEEP(COLOR(.15,.83,.40,1));return _cAccent;} // #25D366
static id WABG(void){if(!_cWaBg)_cWaBg=KEEP(COLOR(.93,.90,.85,1));return _cWaBg;} // beige chat bg
static id WABUBBLE(void){if(!_cBubble)_cBubble=KEEP(COLOR(.85,.97,.78,1));return _cBubble;} // light green mine
static id SYM(const char*n){ id img=((id(*)(id,SEL,id))objc_msgSend)(C("UIImage"),S("systemImageNamed:"),NS(n));
 return img; }
static void HAPTIC(void){ id g=((id(*)(id,SEL,NSInteger))objc_msgSend)(M(C("UIImpactFeedbackGenerator"),"alloc"),S("initWithStyle:"),1);
 if(g){M(g,"prepare");M(g,"impactOccurred");} }
static void ROUND(id v,CGFloat r){id layer=M(v,"layer");SETF(layer,"setCornerRadius:",r);SETB(layer,"setMasksToBounds:",YES);}
static id LABEL(id parent,CGRect f,id text,CGFloat size,BOOL bold,id color){
 id l=NEW("UILabel",f);SET(l,"setText:",text);SET(l,"setFont:",FONT(size,bold));SET(l,"setTextColor:",color);
 SETI(l,"setNumberOfLines:",0);M1(parent,"addSubview:",l);return l;}
static id BUTTON(id parent,CGRect f,id title,id target,SEL act,BOOL primary){
 id b=((id(*)(id,SEL,NSInteger))objc_msgSend)(C("UIButton"),S("buttonWithType:"),1);
 ((void(*)(id,SEL,CGRect))objc_msgSend)(b,S("setFrame:"),f);
 ((void(*)(id,SEL,id,NSUInteger))objc_msgSend)(b,S("setTitle:forState:"),title,0);
 SET(M(b,"titleLabel"),"setFont:",FONT(16,YES));
 ((void(*)(id,SEL,id,NSUInteger))objc_msgSend)(b,S("setTitleColor:forState:"),primary?COLOR(1,1,1,1):COLOR(0,.48,1,1),0);
 SET(b,"setBackgroundColor:",primary?COLOR(0,.48,1,1):COLOR(.47,.47,.5,.14));ROUND(b,f.size.height/2);
 ((void(*)(id,SEL,id,SEL,NSUInteger))objc_msgSend)(b,S("addTarget:action:forControlEvents:"),target,act,64);
 ((void(*)(id,SEL,id,SEL,NSUInteger))objc_msgSend)(b,S("addTarget:action:forControlEvents:"),target,S("pressDown:"),1);
 ((void(*)(id,SEL,id,SEL,NSUInteger))objc_msgSend)(b,S("addTarget:action:forControlEvents:"),target,S("pressUp:"),64|128|256);
 M1(parent,"addSubview:",b);return b;}
static id FIELD(id parent,CGRect f,id ph,BOOL secure){
 id t=NEW("UITextField",f);SET(t,"setPlaceholder:",ph);SET(t,"setFont:",FONT(17,NO));
 SET(t,"setBackgroundColor:",COLOR(.47,.47,.5,.12));ROUND(t,12);SETB(t,"setSecureTextEntry:",secure);
 SETI(t,"setAutocapitalizationType:",0);SETI(t,"setAutocorrectionType:",1);
 id pad=NEW("UIView",R(0,0,12,f.size.height));SET(t,"setLeftView:",pad);SETI(t,"setLeftViewMode:",3);
 M1(parent,"addSubview:",t);return t;}
static NSInteger COUNT(id a){ if(!a)return 0; if(!((BOOL(*)(id,SEL,SEL))objc_msgSend)(a,S("respondsToSelector:"),S("count")))return 0;
 return ((NSInteger(*)(id,SEL))objc_msgSend)(a,S("count")); }
static id AT(id a,NSInteger i){ if(!a||i<0||i>=COUNT(a))return nil;
 if(!((BOOL(*)(id,SEL,SEL))objc_msgSend)(a,S("respondsToSelector:"),S("objectAtIndex:")))return nil;
 return ((id(*)(id,SEL,NSUInteger))objc_msgSend)(a,S("objectAtIndex:"),(NSUInteger)i); }
static BOOL ISCLASS(id o,const char*n){ return o&&((BOOL(*)(id,SEL,id))objc_msgSend)(o,S("isKindOfClass:"),C(n)); }
static id STR(id o){ return ISCLASS(o,"NSString")?o:NS(""); }
static id DICT(id o){ return ISCLASS(o,"NSDictionary")?o:nil; }
static id KEEP(id o){ if(o)((id(*)(id,SEL))objc_msgSend)(o,S("retain")); return o; }
static id ENC(id v){ if(!v)return NS("");
 id cs=((id(*)(id,SEL,id))objc_msgSend)(C("NSCharacterSet"),S("characterSetWithCharactersInString:"),
   NS("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~"));
 id r=((id(*)(id,SEL,id))objc_msgSend)(STR(v),S("stringByAddingPercentEncodingWithAllowedCharacters:"),cs);
 return r?:NS(""); }
static id GETS(id d,const char*k){ if(!DICT(d))return nil; id v=M1(d,"objectForKey:",NS(k));
 if(ISCLASS(v,"NSNumber"))v=M(v,"stringValue");
 if(!ISCLASS(v,"NSString"))return nil;
 if(((NSInteger(*)(id,SEL))objc_msgSend)(v,S("length"))==0)return nil; return v; }
static BOOL BVAL(id o){ if(ISCLASS(o,"NSNumber")||ISCLASS(o,"NSString"))
   return ((BOOL(*)(id,SEL))objc_msgSend)(o,S("boolValue"));
 return NO; }
static BOOL EQ(id a,const char*b){ return a&&ISCLASS(a,"NSString")&&
 ((BOOL(*)(id,SEL,id))objc_msgSend)(a,S("isEqualToString:"),NS(b)); }
static id _prefs;
static id PREFPATH(void){return NS("/var/mobile/Library/ZChat/prefs.plist");}
static id PREFS(void){ if(!_prefs){ id d=((id(*)(id,SEL,id))objc_msgSend)(C("NSDictionary"),S("dictionaryWithContentsOfFile:"),PREFPATH());
  _prefs=M(C("NSMutableDictionary"),"dictionary"); if(d)((void(*)(id,SEL,id))objc_msgSend)(_prefs,S("addEntriesFromDictionary:"),d);
  ((void(*)(id,SEL))objc_msgSend)(_prefs,S("retain")); } return _prefs; }
static id DEF(id k){ id v=M1(PREFS(),"objectForKey:",k); if(v)return v;
  id d=M(C("NSUserDefaults"),"standardUserDefaults"); return M1(d,"objectForKey:",k); }
static BOOL _prefsDirty;
static void FLUSHPREFS(void){ if(!_prefsDirty)return; _prefsDirty=NO;
  id fm=M(C("NSFileManager"),"defaultManager");
  ((BOOL(*)(id,SEL,id,BOOL,id,void*))objc_msgSend)(fm,S("createDirectoryAtPath:withIntermediateDirectories:attributes:error:"),NS("/var/mobile/Library/ZChat"),YES,nil,(void*)0);
  ((BOOL(*)(id,SEL,id,BOOL))objc_msgSend)(PREFS(),S("writeToFile:atomically:"),PREFPATH(),YES); }
static void SETDEF(id k,id v){ id prefs=PREFS(); id old=M1(prefs,"objectForKey:",k);
  if(old==v)return;
  if(old&&v&&((BOOL(*)(id,SEL,id))objc_msgSend)(old,S("isEqual:"),v))return;
  if(v)((void(*)(id,SEL,id,id))objc_msgSend)(prefs,S("setObject:forKey:"),v,k); else M1(prefs,"removeObjectForKey:",k);
  _prefsDirty=YES;
  if(((BOOL(*)(id,SEL,id))objc_msgSend)(k,S("isEqualToString:"),NS("zc_token")))FLUSHPREFS(); }
static id JSONSTR(id obj){ if(!obj)return nil;
  id data=((id(*)(id,SEL,id,NSUInteger,void*))objc_msgSend)(C("NSJSONSerialization"),S("dataWithJSONObject:options:error:"),obj,0,(void*)0);
  if(!data)return nil; return ((id(*)(id,SEL,id,NSUInteger))objc_msgSend)(M(C("NSString"),"alloc"),S("initWithData:encoding:"),data,4); }
static id JSONPARSE(id str){ if(!str)return nil;
  id data=((id(*)(id,SEL,NSUInteger))objc_msgSend)(str,S("dataUsingEncoding:"),4); if(!data)return nil;
  return ((id(*)(id,SEL,id,NSUInteger,void*))objc_msgSend)(C("NSJSONSerialization"),S("JSONObjectWithData:options:error:"),data,0,(void*)0); }
typedef struct { CGFloat a,b,c,d,tx,ty; } CGAffineTransform;
extern void *dlsym(void*,const char*);
static BOOL REDUCEMOTION(void){ static int cached=-1; if(cached>=0)return cached;
 cached=0; @try{ void *h=dlopen("/System/Library/Frameworks/UIKit.framework/UIKit",2);
  if(h){ typedef BOOL (*Fn)(void); Fn f=(Fn)dlsym(h,"UIAccessibilityIsReduceMotionEnabled");
   if(f)cached=f()?1:0; } }@catch(id ex){} return cached; }
// One cheap spring: transform+alpha only (GPU compositor, zero layout/reflow).
static void SPRING(id v,CGAffineTransform from,double dur){
 if(!v)return; @try{
  if(REDUCEMOTION()){ SETF(v,"setAlpha:",1);
   CGAffineTransform idt={1,0,0,1,0,0};
   ((void(*)(id,SEL,CGAffineTransform))objc_msgSend)(v,S("setTransform:"),idt); return; }
  SETF(v,"setAlpha:",0);
  ((void(*)(id,SEL,CGAffineTransform))objc_msgSend)(v,S("setTransform:"),from);
  ((void(*)(id,SEL,double,double,double,double,NSUInteger,id,id))objc_msgSend)(C("UIView"),
   S("animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:"),
   dur,0.0,0.86,0.55,2|4, // AllowUserInteraction|BeginFromCurrentState: never blocks touches
   _Block_copy(^{ SETF(v,"setAlpha:",1);
     CGAffineTransform idt={1,0,0,1,0,0};
     ((void(*)(id,SEL,CGAffineTransform))objc_msgSend)(v,S("setTransform:"),idt); }),nil);
 }@catch(id ex){ SETF(v,"setAlpha:",1); } }
static void POP(id v){ CGAffineTransform t={0.98,0,0,0.98,0,10}; SPRING(v,t,0.32); }
static void SLIDEIN(id v,CGFloat dx){ CGAffineTransform t={0.99,0,0,0.99,dx,6}; SPRING(v,t,0.34); }
static void SCALEANIM(id v,CGFloat from,double dur){ if(!v||REDUCEMOTION())return; @try{
  CGAffineTransform t={from,0,0,from,0,0};
  ((void(*)(id,SEL,CGAffineTransform))objc_msgSend)(v,S("setTransform:"),t);
  ((void(*)(id,SEL,double,double,double,double,NSUInteger,id,id))objc_msgSend)(C("UIView"),
   S("animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:"),
   dur,0.0,0.62,0.7,2|4,
   _Block_copy(^{ CGAffineTransform idt={1,0,0,1,0,0};
     ((void(*)(id,SEL,CGAffineTransform))objc_msgSend)(v,S("setTransform:"),idt); }),nil);
 }@catch(id ex){} }

// NO ivars here: declared UIViewController size != real UIKit size, ivars
// would land on top of UIViewController internal state and crash launch.
static id _server,_display,_user,_pass,_search,_text,_status,_content,_tabbar;
static id _token,_me,_conv,_other; static BOOL _login; static NSInteger _screen;
static id _window,_vc,_selfRef; static BOOL _loadingChats,_loadingMsgs; static id _lastChatsJSON,_lastMsgsJSON; static id _table,_tableData; static NSInteger _tableMode; static NSInteger _tab,_pendingTab;
static id _sendBtn,_timer,_callView,_webView; static BOOL _kbUp; static CGFloat _kbTop;
static BOOL _loadingSignal,_incomingAlert,_incomingVideo; static id _ringPlayer,_ringTimer;
static id _incomingFrom,_incomingCallId,_lastSignalKey;
static NSInteger _badge,_pollCount,_lastMsgCount; static BOOL _inBackground,_seenInit,_animateLast;
static id _seenLast; static NSUInteger _bgTask; static CGFloat _slideDir;
@interface ZDelegate : NSObject <UIApplicationDelegate>
@end
@implementation ZDelegate
- (id)zcView{ return M(_vc,"view"); }
- (CGRect)bounds{return ((CGRect(*)(id,SEL))objc_msgSend)([self zcView],S("bounds"));}
- (void)clear{ id subs=M([self zcView],"subviews"); NSInteger n=((NSInteger(*)(id,SEL))objc_msgSend)(subs,S("count"));
 for(NSInteger i=n-1;i>=0;i--) M(AT(subs,i),"removeFromSuperview"); }
- (void)chrome:(id)title{
 FLUSHPREFS(); _table=nil;
 ((void(*)(id,SEL,BOOL))objc_msgSend)([self zcView],S("endEditing:"),YES);
 CGRect b=[self bounds]; [self clear];
 SET([self zcView],"setBackgroundColor:",BG());
 // real UINavigationBar
 id nav=NEW("UINavigationBar",R(0,0,b.size.width,96));
 SET(nav,"setBarTintColor:",WAGREEN()); SETB(nav,"setPrefersLargeTitles:",NO);
 SET(nav,"setTintColor:",COLOR(1,1,1,1));
 { id attrs=M(C("NSMutableDictionary"),"dictionary");
   ((void(*)(id,SEL,id,id))objc_msgSend)(attrs,S("setObject:forKey:"),COLOR(1,1,1,1),NS("NSColor"));
   ((void(*)(id,SEL,id,id))objc_msgSend)(attrs,S("setObject:forKey:"),FONT(20,YES),NS("NSFont"));
   SET(nav,"setTitleTextAttributes:",attrs); }
 SETB(nav,"setTranslucent:",NO);
 id item=((id(*)(id,SEL,id))objc_msgSend)(M(C("UINavigationItem"),"alloc"),S("initWithTitle:"),title);
 ((void(*)(id,SEL,id,BOOL))objc_msgSend)(nav,S("pushNavigationItem:animated:"),item,NO);
 M1([self zcView],"addSubview:",nav);
 _content=NEW("UIView",R(0,96,b.size.width,b.size.height-96-76));
 M1([self zcView],"addSubview:",_content);
 _status=LABEL([self zcView],R(20,b.size.height-104,b.size.width-40,28),NS(""),13,NO,COLOR(1,.23,.19,1));
 // real UITabBar
 id tab=NEW("UITabBar",R(0,b.size.height-76,b.size.width,76));
 SET(tab,"setBarTintColor:",COLOR(1,1,1,1)); SETB(tab,"setTranslucent:",NO);
 SET(tab,"setDelegate:",(id)self); SET(tab,"setTintColor:",WAGREEN());
 SET(tab,"setUnselectedItemTintColor:",COLOR(.35,.4,.38,1));
 id items=M(C("NSMutableArray"),"array");
 const char *tabs[4]={"Chats","Calls","QR","You"};
 const char *icons[4]={"message.fill","phone.fill","qrcode","person.crop.circle.fill"};
 for(int i=0;i<4;i++){ id ti=((id(*)(id,SEL,id,id,NSInteger))objc_msgSend)(M(C("UITabBarItem"),"alloc"),S("initWithTitle:image:tag:"),NS(tabs[i]),SYM(icons[i]),i);
   M1(items,"addObject:",ti); }
 ((void(*)(id,SEL,id,BOOL))objc_msgSend)(tab,S("setItems:animated:"),items,NO);
 NSInteger sel=_tab; if(sel<0||sel>3)sel=0; SET(tab,"setSelectedItem:",AT(items,sel));
 M1([self zcView],"addSubview:",tab);_tabbar=KEEP(tab); _content=KEEP(_content); _status=KEEP(_status);
 if(_slideDir!=0){ SLIDEIN(_content,_slideDir); _slideDir=0; } else POP(_content);
 if(_badge>0){ id its=M(tab,"items"); id it0=AT(its,0);
   if(it0)SET(it0,"setBadgeValue:",((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%ld"),(long)_badge)); }
 if(_kbUp)[self layoutKB];
}
- (void)tabBar:(id)tab didSelectItem:(id)item{
 // Never rebuild/remove the tab bar inside its own delegate callback:
 // that (plus dangling autoreleased JSON in statics) kicked users out.
 _pendingTab=item?((NSInteger(*)(id,SEL))objc_msgSend)(item,S("tag")):0;
 ((void(*)(id,SEL,SEL,id,double))objc_msgSend)((id)self,S("performSelector:withObject:afterDelay:"),S("handleTab"),nil,0.0); }
- (void)handleTab{ HAPTIC(); NSInteger t=_pendingTab; if(t<0||t>3)t=0;
 if(t==_tab&&_screen!=2&&_content)return;
 _slideDir=(t>_tab)?28:-28; _tab=t;
 if(t==1)[self tabCalls]; else if(t==2)[self tabQR]; else if(t==3)[self tabYou];
 else if(_token)[self home]; else [self auth]; }
// UITableView data source / delegate (real native table, cell reuse)
- (NSInteger)tableView:(id)tv numberOfRowsInSection:(NSInteger)sec{
 return COUNT(_tableData); }
- (CGFloat)tableView:(id)tv heightForRowAtIndexPath:(id)ip{ return _tableMode==2?56:62; }
- (id)tableView:(id)tv cellForRowAtIndexPath:(id)ip{
 NSInteger row=((NSInteger(*)(id,SEL))objc_msgSend)(ip,S("row"));
 id cell=M1(tv,"dequeueReusableCellWithIdentifier:",NS("zc"));
 if(!cell)cell=((id(*)(id,SEL,NSInteger,id))objc_msgSend)(M(C("UITableViewCell"),"alloc"),S("initWithStyle:reuseIdentifier:"),1,NS("zc"));
 { CGAffineTransform idt={1,0,0,1,0,0};
   ((void(*)(id,SEL,CGAffineTransform))objc_msgSend)(cell,S("setTransform:"),idt);
   SETF(cell,"setAlpha:",1); }
 id d=DICT(AT(_tableData,row)); id tl=M(cell,"textLabel"); id dl=M(cell,"detailTextLabel");
 if(!d){ SET(tl,"setText:",NS("")); if(dl)SET(dl,"setText:",NS("")); return cell; }
 SETI(tl,"setNumberOfLines:",0); SET(tl,"setFont:",FONT(16,NO));
 if(_tableMode==1){ id other=DICT(M1(d,"objectForKey:",NS("other")));
   SET(tl,"setText:",STR(other?M1(other,"objectForKey:",NS("displayName")):nil));
   if(dl)SET(dl,"setText:",STR(other?M1(other,"objectForKey:",NS("username")):nil));
   id last=DICT(M1(d,"objectForKey:",NS("last")));
   if(last&&dl){ id lt=STR(M1(last,"objectForKey:",NS("text")));
     id lf=STR(M1(last,"objectForKey:",NS("from")));
     BOOL lmine=_me&&((BOOL(*)(id,SEL,id))objc_msgSend)(lf,S("isEqualToString:"),STR(M1(_me,"objectForKey:",NS("username"))));
     SET(dl,"setText:",((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%@%@"),lmine?NS("You: "):NS(""),lt)); }
   SETI(cell,"setAccessoryType:",1); SET(cell,"setBackgroundColor:",CARD());
   SET(tl,"setTextColor:",LABELC()); if(dl)SET(dl,"setTextColor:",SECC());
   id iv=M(cell,"imageView"); if(iv){SET(iv,"setImage:",SYM("person.crop.circle.fill"));SET(iv,"setTintColor:",WAACCENT());}
 } else {
   id from=STR(M1(d,"objectForKey:",NS("from")));
   BOOL mine=_me&&((BOOL(*)(id,SEL,id))objc_msgSend)(from,S("isEqualToString:"),STR(M1(_me,"objectForKey:",NS("username"))));
   SET(tl,"setText:",STR(M1(d,"objectForKey:",NS("text"))));
   if(dl)SET(dl,"setText:",mine?NS("You"):from);
   SETI(cell,"setAccessoryType:",0);
   id reacts=DICT(M1(d,"objectForKey:",NS("reactions")));
   if(reacts&&COUNT(M(reacts,"allValues"))>0&&dl)SET(dl,"setText:",((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%@  ❤️ tap to react"),mine?NS("You"):from));
   else if(dl)SET(dl,"setText:",((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%@  ·  tap ❤️"),mine?NS("You"):from));
   SET(cell,"setBackgroundColor:",mine?WABUBBLE():COLOR(1,1,1,1));
   SET(tl,"setTextColor:",COLOR(.07,.09,.08,1));
   if(dl)SET(dl,"setTextColor:",COLOR(.4,.45,.42,1));
   id iv2=M(cell,"imageView"); if(iv2)SET(iv2,"setImage:",nil);
 }
 return cell; }
- (void)tableView:(id)tv willDisplayCell:(id)cell forRowAtIndexPath:(id)ip{
 if(_tableMode!=2||!_animateLast)return;
 NSInteger row=((NSInteger(*)(id,SEL))objc_msgSend)(ip,S("row"));
 if(row!=COUNT(_tableData)-1)return; _animateLast=NO;
 CGAffineTransform t={0.95,0,0,0.95,0,10}; SPRING(cell,t,0.30); }
- (void)tableView:(id)tv didSelectRowAtIndexPath:(id)ip{
 ((void(*)(id,SEL,id,BOOL))objc_msgSend)(tv,S("deselectRowAtIndexPath:animated:"),ip,NO);
 if(_tableMode==2){ NSInteger r2=((NSInteger(*)(id,SEL))objc_msgSend)(ip,S("row"));
   id m=DICT(AT(_tableData,r2)); id mid=m?M1(m,"objectForKey:",NS("id")):nil;
   if(mid){ HAPTIC(); id body=M(C("NSMutableDictionary"),"dictionary");
     ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),mid,NS("msgId"));
     ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),NS("❤️"),NS("emoji"));
     [self api:NS("/api/react") method:NS("POST") body:body done:^(id j,id e){ if(!e)[self loadMsgs]; }]; }
   return; }
 if(_tableMode!=1)return;
 NSInteger row=((NSInteger(*)(id,SEL))objc_msgSend)(ip,S("row"));
 id c=DICT(AT(_tableData,row)); if(!c)return; id other=DICT(M1(c,"objectForKey:",NS("other"))); if(!other)return;
 _other=KEEP(STR(M1(other,"objectForKey:",NS("username")))); _conv=KEEP(M1(c,"objectForKey:",NS("id")));
 if(!_conv)return;
 [self room:STR(M1(other,"objectForKey:",NS("displayName")))]; }
- (void)showTable:(id)list mode:(NSInteger)mode y:(CGFloat)y{
 if(!_content)return; if(!ISCLASS(list,"NSArray"))list=M(C("NSArray"),"array");
 _tableMode=mode;
 NSInteger n=COUNT(list);
 if(mode==2&&n>50){ id sub=M(C("NSMutableArray"),"array");
   for(NSInteger i=n-50;i<n;i++)M1(sub,"addObject:",AT(list,i)); list=sub; }
 _tableData=KEEP(list);
 CGRect b=[self bounds];
 if(!_table){ _table=NEW("UITableView",R(0,y,b.size.width,b.size.height-96-76-y));
   SET(_table,"setDataSource:",(id)self); SET(_table,"setDelegate:",(id)self);
   SET(_table,"setBackgroundColor:",mode==2?WABG():BG()); SETI(_table,"setSeparatorStyle:",1);
   id rc=M(M(C("UIRefreshControl"),"alloc"),"init");
   if(rc){ ((void(*)(id,SEL,id,SEL,NSUInteger))objc_msgSend)(rc,S("addTarget:action:forControlEvents:"),(id)self,S("pullRefresh:"),4096);
     SET(_table,"setRefreshControl:",rc); }
   _table=KEEP(_table); M1(_content,"addSubview:",_table); }
 M(_table,"reloadData");
 if(mode==2&&COUNT(list)>0){ id ip=((id(*)(id,SEL,NSInteger,NSInteger))objc_msgSend)(C("NSIndexPath"),S("indexPathForRow:inSection:"),COUNT(list)-1,0);
   ((void(*)(id,SEL,id,NSInteger,BOOL))objc_msgSend)(_table,S("scrollToRowAtIndexPath:atScrollPosition:animated:"),ip,2,NO); }
 if(_kbUp)[self layoutKB]; }
- (void)pullRefresh:(id)rc{ HAPTIC(); _lastChatsJSON=nil; _lastMsgsJSON=nil;
 if(_screen==2)[self loadMsgs]; else [self loadChats];
 ((void(*)(id,SEL,SEL,id,double))objc_msgSend)(rc,S("performSelector:withObject:afterDelay:"),S("endRefreshing"),nil,0.8); }
- (BOOL)textFieldShouldReturn:(id)f{ if(f==_text)[self doSend]; else if(f==_search)[self doSearch];
 else if(f==_pass)[self doAuth]; return YES; }
- (void)pressDown:(id)b{ if(!b||REDUCEMOTION())return; @try{
  CGAffineTransform t={0.96,0,0,0.96,0,0};
  ((void(*)(id,SEL,double,double,NSUInteger,id,id))objc_msgSend)(C("UIView"),
   S("animateWithDuration:delay:options:animations:completion:"),0.12,0.0,2|4|131072,
   _Block_copy(^{ ((void(*)(id,SEL,CGAffineTransform))objc_msgSend)(b,S("setTransform:"),t); }),nil);
 }@catch(id ex){} }
- (void)pressUp:(id)b{ SCALEANIM(b,0.96,0.28); }
- (void)say:(id)t{ if(_status)SET(_status,"setText:",t); }
- (void)setFrame:(id)v rect:(CGRect)f{ if(v)((void(*)(id,SEL,CGRect))objc_msgSend)(v,S("setFrame:"),f); }
// Keyboard: composer+Send ride above the keyboard, tab bar hides, table
// shrinks so last messages stay visible; auth/search content shifts up
// only if the focused field would be covered. Restored on hide.
- (void)layoutKB{ [self layoutKBAnim:NO]; }
- (void)layoutKBAnim:(BOOL)anim{
 if(anim&&!REDUCEMOTION()){ @try{
  ((void(*)(id,SEL,double,double,NSUInteger,id,id))objc_msgSend)(C("UIView"),
   S("animateWithDuration:delay:options:animations:completion:"),0.25,0.0,2|4|131072,
   _Block_copy(^{ [self layoutKBBody]; }),nil); return;
 }@catch(id ex){} }
 [self layoutKBBody]; }
- (void)layoutKBBody{ CGRect b=[self bounds]; CGFloat w=b.size.width,h=b.size.height;
 if(!_kbUp){ if(_tabbar)SETB(_tabbar,"setHidden:",NO);
   [self setFrame:_content rect:R(0,96,w,h-96-76)];
   [self setFrame:_status rect:R(20,h-104,w-40,28)];
   if(_screen==2){ [self setFrame:_text rect:R(12,h-128,w-84,48)];
     [self setFrame:_sendBtn rect:R(w-64,h-128,52,48)];
     [self setFrame:_table rect:R(0,56,w,h-96-76-56)]; }
   return; }
 CGFloat top=_kbTop; if(top<=0||top>h)top=h-260;
 if(_tabbar)SETB(_tabbar,"setHidden:",YES);
 if(_screen==2){ [self setFrame:_content rect:R(0,96,w,h-96-76)];
   [self setFrame:_text rect:R(12,top-56,w-84,48)];
   [self setFrame:_sendBtn rect:R(w-64,top-56,52,48)];
   [self setFrame:_status rect:R(20,top-88,w-40,28)];
   CGFloat th=top-216; if(th<80)th=80;
   [self setFrame:_table rect:R(0,56,w,th)]; }
 else { id cand[5]={_server,_display,_user,_pass,_search}; id f=nil;
   for(int i=0;i<5;i++){ id c=cand[i];
     if(c&&M(c,"superview")==_content&&((BOOL(*)(id,SEL))objc_msgSend)(c,S("isFirstResponder"))){f=c;break;} }
   CGFloat delta=0;
   if(f){ CGRect ff=((CGRect(*)(id,SEL))objc_msgSend)(f,S("frame"));
     CGFloat bottom=96+ff.origin.y+ff.size.height, limit=top-76;
     if(bottom>limit)delta=bottom-limit; if(delta>240)delta=240; }
   [self setFrame:_content rect:R(0,96-delta,w,h-96-76)];
   [self setFrame:_status rect:R(20,top-32,w-40,28)]; } }
- (void)kbChange:(id)note{ id info=M(note,"userInfo");
 id val=info?M1(info,"objectForKey:",NS("UIKeyboardFrameEndUserInfoKey")):nil; if(!val)return;
 CGRect kf=((CGRect(*)(id,SEL))objc_msgSend)(val,S("CGRectValue")); CGRect b=[self bounds];
 if(kf.origin.y>=b.size.height-1){_kbUp=NO;_kbTop=b.size.height;}
 else{_kbUp=YES;_kbTop=kf.origin.y;}
 [self layoutKBAnim:YES]; }
- (void)kbHide:(id)note{ _kbUp=NO; [self layoutKBAnim:YES]; }
- (void)alert:(id)t{ id a=((id(*)(id,SEL,id,id,NSInteger))objc_msgSend)(C("UIAlertController"),S("alertControllerWithTitle:message:preferredStyle:"),NS("ZChat"),t,1);
 id ok=((id(*)(id,SEL,id,NSInteger,id))objc_msgSend)(C("UIAlertAction"),S("actionWithTitle:style:handler:"),NS("OK"),0,nil);
 M1(a,"addAction:",ok); ((void(*)(id,SEL,id,BOOL,id))objc_msgSend)(_vc,S("presentViewController:animated:completion:"),a,YES,nil); }
- (void)stampActive{ double now=((double(*)(id,SEL))objc_msgSend)(M(C("NSDate"),"date"),S("timeIntervalSince1970"))*1000.0;
 SETDEF(NS("zc_last_active"),((id(*)(id,SEL,double))objc_msgSend)(C("NSNumber"),S("numberWithDouble:"),now)); FLUSHPREFS(); }
- (void)applicationWillResignActive:(id)app{ [self stampActive]; }
- (void)applicationDidEnterBackground:(id)app{ _inBackground=YES; [self stampActive];
 if(!_token)return;
 // Brief grace (~30s system limit): keep 2s polling alive so a message/call
 // arriving just after backgrounding still notifies + rings. NOT APNs: once
 // iOS suspends us (or the app is closed) nothing arrives until reopen.
 @try{ id ui=M(C("UIApplication"),"sharedApplication");
  if(_bgTask==0)_bgTask=((NSUInteger(*)(id,SEL,id,id))objc_msgSend)(ui,
   S("beginBackgroundTaskWithName:expirationHandler:"),NS("ZChatPoll"),
   (id)_Block_copy(^{ [self endBgTask]; }));
 }@catch(id ex){}
 [self pollTick]; }
- (void)endBgTask{ if(_bgTask==0)return; NSUInteger t=_bgTask; _bgTask=0;
 @try{ ((void(*)(id,SEL,NSUInteger))objc_msgSend)(M(C("UIApplication"),"sharedApplication"),
  S("endBackgroundTask:"),t); }@catch(id ex){} }
- (void)applicationWillEnterForeground:(id)app{ _inBackground=NO; [self endBgTask]; }
- (void)applicationDidBecomeActive:(id)app{ _inBackground=NO; [self endBgTask];
 @try{ dlopen("/System/Library/Frameworks/UserNotifications.framework/UserNotifications",2);
  id center=M(C("UNUserNotificationCenter"),"currentNotificationCenter");
  if(center)M(center,"removeAllDeliveredNotifications"); }@catch(id ex){}
 if(_screen==1||_screen==2)[self setBadge:0];
 if(_token)[self pollTick]; }
- (void)applicationWillTerminate:(id)app{ FLUSHPREFS(); }
- (void)tabChats{ _tab=0; if(_token)[self home]; else [self auth]; }
- (void)tabCalls{ _tab=1; _screen=3; [self chrome:NS("Calls")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 LABEL(_content,R(20,20,w,34),NS("Calls"),24,YES,COLOR(0,0,0,1));
 LABEL(_content,R(20,64,w,110),NS("Open a chat, then tap Call or Video for a real WebRTC call screen. Incoming calls ring + notify while ZChat is open or briefly backgrounded (checked every 2s). No APNs/CallKit: fully closed = no ring until reopened. Calls may fail on strict NAT."),16,NO,COLOR(.3,.3,.35,1));
 BUTTON(_content,R(20,170,w,52),NS("Go to Chats"),self,S("tabChats"),YES);
 LABEL(_content,R(20,236,w,28),NS("Tap a person to open chat + call"),16,YES,LABELC());
 id cached=JSONPARSE(DEF(NS("zc_chats"))); if(cached)[self showTable:cached mode:1 y:272]; }
- (void)tabQR{ _tab=2; if(!_token){[self auth];return;} _screen=4; [self chrome:NS("QR")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 id qr=_me?STR(M1(_me,"objectForKey:",NS("qr"))):NS("");
 LABEL(_content,R(20,20,w,34),NS("My QR code"),24,YES,COLOR(0,0,0,1));
 LABEL(_content,R(20,64,w,40),qr,20,YES,COLOR(0,.48,1,1));
 LABEL(_content,R(20,112,w,70),NS("Share this code. To add someone, paste their zchat:username below."),16,NO,COLOR(.3,.3,.35,1));
 id qimg=[self qrImage:qr];
 if(qimg){ id iv=NEW("UIImageView",R(b.size.width/2-80,150,160,160));
   SET(iv,"setImage:",qimg); SETI(iv,"setContentMode:",1);
   SET(iv,"setBackgroundColor:",COLOR(1,1,1,1)); ROUND(iv,16); M1(_content,"addSubview:",iv); POP(iv); }
 _search=FIELD(_content,R(20,326,w,50),NS("zchat:username"),NO);
 SET(_search,"setDelegate:",(id)self);
 BUTTON(_content,R(20,386,w,52),NS("Add / Open chat"),self,S("doSearch"),YES);
 BUTTON(_content,R(20,446,w,48),NS("Share my code"),self,S("shareCode"),NO);
 if(_kbUp)[self layoutKB]; }
- (void)tabYou{ _tab=3; if(!_token){[self auth];return;} _screen=5; [self chrome:NS("You")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 id name=_me?STR(M1(_me,"objectForKey:",NS("displayName"))):NS("ZChat");
 id un=_me?STR(M1(_me,"objectForKey:",NS("username"))):NS("");
 LABEL(_content,R(20,20,w,36),name,26,YES,COLOR(0,0,0,1));
 LABEL(_content,R(20,62,w,30),un,17,NO,COLOR(.5,.5,.55,1));
 LABEL(_content,R(20,104,w,60),NS("Signed in. Login, contacts and chats are remembered on this iPhone."),16,NO,COLOR(.3,.3,.35,1));
 LABEL(_content,R(20,170,w,30),NS("ZChat 1.4.0 · Native iOS"),15,NO,SECC());
 id srv=DEF(NS("zc_server")); LABEL(_content,R(20,202,w,44),srv?:NS("https://zchat-real.taym-ztr.workers.dev"),13,NO,SECC());
 BUTTON(_content,R(20,254,w,52),NS("Enable notifications"),self,S("enableNotifs"),YES);
 LABEL(_content,R(20,312,w,44),NS("Local alerts + badge while open or briefly backgrounded. No APNs: closed app = no alerts until reopened."),13,NO,SECC());
 BUTTON(_content,R(20,362,w,48),NS("Share my code"),self,S("shareCode"),NO);
 BUTTON(_content,R(20,418,w,48),NS("Clear saved chats"),self,S("clearCache"),NO);
 BUTTON(_content,R(20,474,w,48),NS("Logout"),self,S("doLogout"),NO); }
- (id)qrImage:(id)text{ if(!text||((NSInteger(*)(id,SEL))objc_msgSend)(STR(text),S("length"))==0)return nil;
 @try{ id data=((id(*)(id,SEL,NSUInteger))objc_msgSend)(STR(text),S("dataUsingEncoding:"),4);
  id f=((id(*)(id,SEL,id))objc_msgSend)(C("CIFilter"),S("filterWithName:"),NS("CIQRCodeGenerator"));
  if(!f)return nil;
  ((void(*)(id,SEL,id,id))objc_msgSend)(f,S("setValue:forKey:"),data,NS("inputMessage"));
  ((void(*)(id,SEL,id,id))objc_msgSend)(f,S("setValue:forKey:"),NS("M"),NS("inputCorrectionLevel"));
  id ci=M(f,"outputImage"); if(!ci)return nil;
  // scale up with nearest neighbour via transform
  typedef struct { CGFloat a,b,c,d,tx,ty; } ZAffine;
  ZAffine tr={8,0,0,8,0,0};
  id scaled=((id(*)(id,SEL,ZAffine))objc_msgSend)(ci,S("imageByApplyingTransform:"),tr);
  id ctx=M(C("CIContext"),"context");
  void *cg=((void*(*)(id,SEL,id,CGRect))objc_msgSend)(ctx,S("createCGImage:fromRect:"),scaled,
    ((CGRect(*)(id,SEL))objc_msgSend)(scaled,S("extent")));
  if(!cg)return nil;
  return ((id(*)(id,SEL,void*))objc_msgSend)(C("UIImage"),S("imageWithCGImage:"),cg);
 }@catch(id ex){ return nil; } }
- (void)shareCode{ HAPTIC(); id qr=_me?STR(M1(_me,"objectForKey:",NS("qr"))):NS("zchat:");
 id txt=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("Chat with me on ZChat: %@"),qr);
 id items=M1(C("NSArray"),"arrayWithObject:",txt);
 id vc=((id(*)(id,SEL,id,id))objc_msgSend)(M(C("UIActivityViewController"),"alloc"),S("initWithActivityItems:applicationActivities:"),items,nil);
 if(vc)((void(*)(id,SEL,id,BOOL,id))objc_msgSend)(_vc,S("presentViewController:animated:completion:"),vc,YES,nil); }
- (void)clearCache{ SETDEF(NS("zc_chats"),nil); _lastChatsJSON=nil; _lastMsgsJSON=nil;
 [self say:NS("Saved chats cleared. Login kept.")]; [self alert:NS("Saved chat cache cleared. Your login is kept.")]; }
- (void)startApp{ _token=KEEP(DEF(NS("zc_token")));
 if(_token){ _me=KEEP(DICT(JSONPARSE(DEF(NS("zc_me"))))); [self home];
   [self api:NS("/api/me") method:NS("GET") body:nil done:^(id j,id e){
     if(j){_me=KEEP(DICT(M1(j,"objectForKey:",NS("user")))); SETDEF(NS("zc_me"),JSONSTR(_me)); }
     else if(e&&((BOOL(*)(id,SEL,id))objc_msgSend)(e,S("containsString:"),NS("login"))){ _token=nil;_me=nil;SETDEF(NS("zc_token"),nil);SETDEF(NS("zc_me"),nil);[self auth]; }
     else [self say:NS("Offline — showing saved chats.")]; }]; }
 else { if(DEF(NS("zc_user")))_login=YES; [self auth]; } }
- (BOOL)application:(id)app didFinishLaunchingWithOptions:(id)opts{
 _selfRef=((id(*)(id,SEL))objc_msgSend)((id)self,S("retain"));
 id screen=M(C("UIScreen"),"mainScreen"); CGRect b=((CGRect(*)(id,SEL))objc_msgSend)(screen,S("bounds"));
 _window=NEW("UIWindow",b);
 _vc=M(M(C("UIViewController"),"alloc"),"init");
 SET(_window,"setRootViewController:",_vc);
 SET(_window,"setBackgroundColor:",COLOR(1,1,1,1));
 id v=[self zcView]; SET(v,"setBackgroundColor:",COLOR(1,1,1,1));
 LABEL(v,R(20,b.size.height/2-90,b.size.width-40,60),NS("ZChat"),44,YES,COLOR(0,0,0,1));
 LABEL(v,R(20,b.size.height/2-24,b.size.width-40,30),NS("Native iOS app by taym / ZTR"),16,NO,COLOR(.5,.5,.55,1));
 BUTTON(v,R(40,b.size.height/2+30,b.size.width-80,54),NS("Open ZChat"),self,S("startApp"),YES);
 M(_window,"makeKeyAndVisible");
 id nc=M(C("NSNotificationCenter"),"defaultCenter");
 ((void(*)(id,SEL,id,SEL,id,id))objc_msgSend)(nc,S("addObserver:selector:name:object:"),(id)self,S("kbChange:"),NS("UIKeyboardWillChangeFrameNotification"),nil);
 ((void(*)(id,SEL,id,SEL,id,id))objc_msgSend)(nc,S("addObserver:selector:name:object:"),(id)self,S("kbHide:"),NS("UIKeyboardWillHideNotification"),nil);
 if(!_timer){ _timer=KEEP(((id(*)(id,SEL,double,id,SEL,id,BOOL))objc_msgSend)(C("NSTimer"),
   S("scheduledTimerWithTimeInterval:target:selector:userInfo:repeats:"),2.0,(id)self,S("pollTick"),nil,YES));
   ((void(*)(id,SEL,double))objc_msgSend)(_timer,S("setTolerance:"),0.25);
   ((void(*)(id,SEL,id,id))objc_msgSend)(M(C("NSRunLoop"),"mainRunLoop"),S("addTimer:forMode:"),_timer,NS("kCFRunLoopCommonModes")); }
 if(DEF(NS("zc_token"))){ [self setupNotifications]; ((void(*)(id,SEL,SEL,id,CGFloat))objc_msgSend)((id)self,S("performSelector:withObject:afterDelay:"),S("startApp"),nil,0.35); }
 return YES;
}
- (void)auth{ _screen=0; _tab=0; [self chrome:NS("ZChat")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 LABEL(_content,R(20,14,w,30),_login?NS("Login"):NS("Create account"),22,YES,COLOR(0,0,0,1));
 _server=FIELD(_content,R(20,54,w,50),NS("Server URL"),NO);
 id sv=DEF(NS("zc_server")); SET(_server,"setText:",(sv&&((NSInteger(*)(id,SEL))objc_msgSend)(sv,S("length"))>0)?sv:NS("https://zchat-real.taym-ztr.workers.dev"));
 _display=FIELD(_content,R(20,114,w,50),NS("Display name"),NO);
 if(DEF(NS("zc_display")))SET(_display,"setText:",DEF(NS("zc_display")));
 _user=FIELD(_content,R(20,174,w,50),NS("Username"),NO);
 if(DEF(NS("zc_user")))SET(_user,"setText:",DEF(NS("zc_user")));
 _pass=FIELD(_content,R(20,234,w,50),NS("Password"),YES);
 if(_login)SETB(_display,"setHidden:",YES);
 BUTTON(_content,R(20,298,w,52),_login?NS("Login"):NS("Create account"),self,S("doAuth"),YES);
 BUTTON(_content,R(20,362,w,48),_login?NS("Create instead"):NS("Login instead"),self,S("toggleAuth"),NO);
 LABEL(_content,R(20,424,w,60),NS("Native iOS app. Real account on your ZChat server; password hashed server-side. Set Server URL to your deployed backend."),14,NO,COLOR(.5,.5,.55,1));
 if(_kbUp)[self layoutKB];
}
- (void)toggleAuth{ _login=!_login; [self auth]; }
- (void)doAuth{ id server=M(_server,"text"); SETDEF(NS("zc_server"),server);
 id body=M(C("NSMutableDictionary"),"dictionary");
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),M(_user,"text")?:NS(""),NS("username"));
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),M(_pass,"text")?:NS(""),NS("password"));
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),M(_display,"text")?:NS(""),NS("displayName"));
 [self say:NS("Connecting...")];
 [self api:_login?NS("/api/login"):NS("/api/signup") method:NS("POST") body:body done:^(id j,id e){
   if(e){[self say:e];return;} _token=KEEP(STR(M1(j,"objectForKey:",NS("token")))); _me=KEEP(DICT(M1(j,"objectForKey:",NS("user"))));
   SETDEF(NS("zc_token"),_token); SETDEF(NS("zc_me"),JSONSTR(_me));
   SETDEF(NS("zc_user"),M1(_me,"objectForKey:",NS("username")));
   SETDEF(NS("zc_display"),M1(_me,"objectForKey:",NS("displayName"))); [self setupNotifications]; [self home]; }]; }
- (void)api:(id)path method:(id)method body:(id)body done:(void(^)(id,id))doneIn{ void(^done)(id,id)=_Block_copy(doneIn);
 id server=DEF(NS("zc_server")); if(!server||((NSInteger(*)(id,SEL))objc_msgSend)(server,S("length"))==0){
   done(nil,NS("Set Server URL first (deployed ZChat backend).")); return; }
 id urlStr=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%@%@"),server,path);
 id url=M1(C("NSURL"),"URLWithString:",urlStr);
 id req=((id(*)(id,SEL,id))objc_msgSend)(C("NSMutableURLRequest"),S("requestWithURL:"),url);
 SET(req,"setHTTPMethod:",method);
 ((void(*)(id,SEL,double))objc_msgSend)(req,S("setTimeoutInterval:"),15.0);
 ((void(*)(id,SEL,id,id))objc_msgSend)(req,S("setValue:forHTTPHeaderField:"),NS("application/json"),NS("Content-Type"));
 if(_token){ id auth=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("Bearer %@"),_token);
   ((void(*)(id,SEL,id,id))objc_msgSend)(req,S("setValue:forHTTPHeaderField:"),auth,NS("Authorization")); }
 if(body){ id data=((id(*)(id,SEL,id,NSUInteger,void*))objc_msgSend)(C("NSJSONSerialization"),S("dataWithJSONObject:options:error:"),body,0,(void*)0);
   SET(req,"setHTTPBody:",data); }
 id session=M(C("NSURLSession"),"sharedSession");
 id task=((id(*)(id,SEL,id,id))objc_msgSend)(session,S("dataTaskWithRequest:completionHandler:"),req,
   _Block_copy(^(id data,id resp,id err){
     id j=nil; id e=nil;
     if(err||!data)e=NS("Network error. Check Server URL.");
     else { j=((id(*)(id,SEL,id,NSUInteger,void*))objc_msgSend)(C("NSJSONSerialization"),S("JSONObjectWithData:options:error:"),data,0,(void*)0);
       if(!DICT(j)){j=nil;e=NS("Bad server reply.");} else { id er=M1(j,"objectForKey:",NS("error")); e=ISCLASS(er,"NSString")?er:nil; } }
     if(e)j=nil;
     id main=M(C("NSOperationQueue"),"mainQueue");
     ((void(*)(id,SEL,id))objc_msgSend)(main,S("addOperationWithBlock:"),^{ done(j,e); });
   }));
 M(task,"resume");
}
- (void)home{ if(_screen==2)_slideDir=-28; _screen=1; _tab=0; [self setBadge:0]; _lastChatsJSON=nil; _loadingChats=NO; [self chrome:NS("Chats")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 id name=_me?STR(M1(_me,"objectForKey:",NS("displayName"))):NS("ZChat");
 id qr=_me?STR(M1(_me,"objectForKey:",NS("qr"))):NS("");
 LABEL(_content,R(20,12,w,30),name,20,YES,LABELC());
 LABEL(_content,R(20,44,w,26),qr,15,NO,COLOR(.5,.5,.55,1));
 _search=FIELD(_content,R(20,80,w-96,48),NS("Search username / zchat:code"),NO);
 SET(_search,"setDelegate:",(id)self); SETI(_search,"setReturnKeyType:",6);
 BUTTON(_content,R(w-66,80,86,48),NS("Search"),self,S("doSearch"),YES);
 BUTTON(_content,R(20,140,110,44),NS("Logout"),self,S("doLogout"),NO);
 LABEL(_content,R(20,196,w,28),NS("Conversations · pull to refresh"),18,YES,LABELC());
 if(_kbUp)[self layoutKB];
 [self loadChats];
}
- (void)doLogout{ if(_callView)[self closeCall];
 _incomingAlert=NO;_lastSignalKey=nil;_incomingFrom=nil;_incomingCallId=nil;
 _seenInit=NO;_seenLast=nil;[self setBadge:0];
 _token=nil;_me=nil;SETDEF(NS("zc_token"),nil);SETDEF(NS("zc_me"),nil);
 SETDEF(NS("zc_chats"),nil); _login=YES; [self auth]; }
- (void)doSearch{ id q=STR(M(_search,"text")); if(((NSInteger(*)(id,SEL))objc_msgSend)(q,S("length"))==0){[self say:NS("Type a username first.")];return;}
 q=((id(*)(id,SEL,id,id))objc_msgSend)(q,S("stringByReplacingOccurrencesOfString:withString:"),NS("zchat:"),NS(""));
 id path=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("/api/users?q=%@"),q);
 [self api:path method:NS("GET") body:nil done:^(id j,id e){ if(e){[self say:e];return;}
   id users=M1(j,"objectForKey:",NS("users"));
   if(COUNT(users)==0){[self say:NS("No user found. They must create an account first.")];return;}
   id u=DICT(AT(users,0)); if(!u){[self say:NS("No user found.")];return;}
   [self startChat:STR(M1(u,"objectForKey:",NS("username")))]; }]; }
- (void)startChat:(id)un{ id body=M(C("NSMutableDictionary"),"dictionary");
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),un,NS("username"));
 [self api:NS("/api/conversations") method:NS("POST") body:body done:^(id j,id e){ if(e){[self say:e];return;}
   _conv=KEEP(M1(j,"objectForKey:",NS("id"))); id other=DICT(M1(j,"objectForKey:",NS("other")));
   _other=KEEP(STR(other?M1(other,"objectForKey:",NS("username")):nil)); [self room:STR(other?M1(other,"objectForKey:",NS("displayName")):nil)]; }]; }
- (void)clearTagged{ id subs=M(_content,"subviews"); NSInteger n=((NSInteger(*)(id,SEL))objc_msgSend)(subs,S("count"));
 for(NSInteger i=n-1;i>=0;i--){ id v=AT(subs,i); if(((NSInteger(*)(id,SEL))objc_msgSend)(v,S("tag"))==777)M(v,"removeFromSuperview"); } }
- (void)renderChats:(id)list{ [self showTable:list mode:1 y:232]; }
- (void)loadChats{ if(_loadingChats||!_token)return; _loadingChats=YES;
 id cachedStr=DEF(NS("zc_chats")); id cached=JSONPARSE(cachedStr);
 if(cached&&!_lastChatsJSON){_lastChatsJSON=KEEP(cachedStr); if(_screen==1)[self renderChats:cached];}
 [self api:NS("/api/conversations") method:NS("GET") body:nil done:^(id j,id e){ _loadingChats=NO;
 if(e||!j){ if(e&&!cached&&_screen==1)[self say:e]; return; }
 id list=M1(j,"objectForKey:",NS("conversations"));
 [self detectNewMessages:list]; // cheap key compare; runs on all screens + bg grace
 id js=JSONSTR(list);
 if(_lastChatsJSON&&js&&((BOOL(*)(id,SEL,id))objc_msgSend)(_lastChatsJSON,S("isEqualToString:"),js))return;
 _lastChatsJSON=KEEP(js); SETDEF(NS("zc_chats"),js);
 if(_screen==1)[self renderChats:list]; }]; }
- (void)openChat:(id)sender{ _other=M(sender,"accessibilityValue"); _conv=M(sender,"accessibilityHint");
 id title=((id(*)(id,SEL,NSUInteger))objc_msgSend)(sender,S("titleForState:"),0); [self room:title]; }
- (void)room:(id)name{ _slideDir=36; _screen=2; _tab=0; _lastMsgCount=0; [self setBadge:0]; name=STR(name); _lastMsgsJSON=nil; _loadingMsgs=NO; [self chrome:name?:NS("Chat")]; CGRect b=[self bounds];
 BUTTON(_content,R(20,8,70,40),NS("Back"),self,S("tabChats"),NO);
 BUTTON(_content,R(b.size.width-190,8,80,40),NS("Call"),self,S("ringCall"),NO);
 BUTTON(_content,R(b.size.width-100,8,80,40),NS("Video"),self,S("ringVideo"),NO);
 _text=KEEP(FIELD([self zcView],R(12,b.size.height-128,b.size.width-84,48),NS("Message"),NO));
 ROUND(_text,24); SET(_text,"setDelegate:",(id)self); SETI(_text,"setReturnKeyType:",7);
 ((void(*)(id,SEL,id,SEL,NSUInteger))objc_msgSend)(_text,S("addTarget:action:forControlEvents:"),(id)self,S("textChanged:"),131072);
 _sendBtn=KEEP(BUTTON([self zcView],R(b.size.width-64,b.size.height-128,52,48),NS("➤"),self,S("doSend"),YES)); SET(_sendBtn,"setBackgroundColor:",WAACCENT()); ROUND(_sendBtn,24); SET(_content,"setBackgroundColor:",WABG());
 if(_kbUp)[self layoutKB];
 [self loadMsgs];
}
- (void)renderMsgs:(id)list{ [self showTable:list mode:2 y:56]; }
- (void)loadMsgs{ if(_loadingMsgs||!_conv)return; _loadingMsgs=YES; id conv=KEEP(_conv);
 id key=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("zc_msgs_%@"),_conv);
 id cachedStr=DEF(key); id cached=JSONPARSE(cachedStr);
 if(cached&&!_lastMsgsJSON){_lastMsgsJSON=KEEP(cachedStr);[self renderMsgs:cached];}
 id path=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("/api/messages?conv=%@&after=0"),_conv);
 [self api:path method:NS("GET") body:nil done:^(id j,id e){ _loadingMsgs=NO; if(e||_screen!=2||conv!=_conv)return;
  id list=M1(j,"objectForKey:",NS("messages")); id js=JSONSTR(list);
  if(_lastMsgsJSON&&js&&((BOOL(*)(id,SEL,id))objc_msgSend)(_lastMsgsJSON,S("isEqualToString:"),js))return;
  NSInteger mc=COUNT(list);
  if(_lastMsgCount>0&&mc>_lastMsgCount)_animateLast=YES;
  _lastMsgCount=mc;
  _lastMsgsJSON=KEEP(js); SETDEF(key,js); [self renderMsgs:list]; }]; }
- (void)textChanged:(id)f{ id t=M(_text,"text");
 BOOL has=t&&((NSInteger(*)(id,SEL))objc_msgSend)(t,S("length"))>0;
 SCALEANIM(_sendBtn,has?0.82:1.06,0.30); }
- (void)doSend{ if(!_conv)return; id t=M(_text,"text"); if(!t||((NSInteger(*)(id,SEL))objc_msgSend)(t,S("length"))==0)return;
 HAPTIC(); SCALEANIM(_sendBtn,0.72,0.34); SET(_text,"setText:",NS("")); id body=M(C("NSMutableDictionary"),"dictionary");
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),_conv,NS("conv"));
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),t,NS("text"));
 [self api:NS("/api/messages") method:NS("POST") body:body done:^(id j,id e){ if(e)[self say:e]; else [self loadMsgs]; }]; }
- (void)ringCall{ [self openCall:NO answer:nil]; }
- (void)ringVideo{ [self openCall:YES answer:nil]; }
// Live polling (2s foreground + brief background grace): messages in room,
// conversation scan everywhere else (new-message notifications/badge), and
// incoming-call signal. Async only; reentrancy-guarded; unchanged JSON
// skips re-render. In-room scan every other tick (4s) to save battery/data.
- (void)pollTick{ if(!_token||_callView)return; _pollCount++;
 if(_screen==2){ [self loadMsgs]; if(_pollCount%2==0)[self loadChats]; }
 else [self loadChats];
 if(_incomingAlert){ // re-alert ring while backgrounded (~every 10s)
   if(_inBackground&&_pollCount%5==0&&_incomingFrom)
     [self postNotif:((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("zc-call-%@"),_incomingCallId?:_incomingFrom)
       title:_incomingVideo?NS("Incoming video call"):NS("Incoming call")
       body:((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%@ is calling on ZChat"),_incomingFrom)];
   return; }
 [self checkSignal]; }
- (void)checkSignal{ if(_loadingSignal||!_token)return; _loadingSignal=YES;
 [self api:NS("/api/signal") method:NS("GET") body:nil done:^(id j,id e){
   _loadingSignal=NO; if(e||!j||_callView||_incomingAlert)return;
   [self handleSignals:j]; }]; }
- (void)handleSignals:(id)j{ id list=nil;
 id sigs=M1(j,"objectForKey:",NS("signals"));
 if(ISCLASS(sigs,"NSArray"))list=sigs;
 if(!list){ id calls=M1(j,"objectForKey:",NS("calls"));
   if(ISCLASS(calls,"NSArray"))list=calls; }
 if(!list){ id one=DICT(M1(j,"objectForKey:",NS("signal")));
   if(!one)one=DICT(M1(j,"objectForKey:",NS("call")));
   if(!one)one=DICT(M1(j,"objectForKey:",NS("incoming")));
   if(!one&&(GETS(j,"from")||GETS(j,"type")))one=j;
   if(one)list=M1(C("NSArray"),"arrayWithObject:",one); }
 BOOL found=NO; id myName=_me?GETS(_me,"username"):nil;
 for(NSInteger i=0;i<COUNT(list);i++){ id sig=DICT(AT(list,i)); if(!sig)continue;
   id payload=DICT(M1(sig,"objectForKey:",NS("payload")));
   if(!payload)payload=DICT(M1(sig,"objectForKey:",NS("data")));
   id type=GETS(sig,"type")?:GETS(sig,"kind")?:GETS(sig,"event");
   if(type)type=M(type,"lowercaseString");
   id ptype=payload?GETS(payload,"type"):nil;
   if(ptype)ptype=M(ptype,"lowercaseString");
   if(EQ(type,"decline")||EQ(type,"answer")||EQ(type,"ice")||EQ(type,"end")||
      EQ(type,"hangup")||EQ(type,"reject")||EQ(type,"cancel"))continue;
   BOOL isCall=EQ(type,"offer")||EQ(type,"call")||EQ(type,"video")||
     EQ(type,"ring")||EQ(type,"incoming")||EQ(ptype,"offer");
   if(!isCall)continue;
   id from=GETS(sig,"from")?:GETS(sig,"fromUser")?:GETS(sig,"caller")?:GETS(sig,"username");
   if(!from&&payload)from=GETS(payload,"from");
   if(!from)continue;
   if(myName&&EQ(from,((const char*(*)(id,SEL))objc_msgSend)(myName,S("UTF8String"))))continue;
   found=YES;
   id callId=GETS(sig,"callId")?:GETS(sig,"id")?:GETS(sig,"call_id");
   if(!callId&&payload)callId=GETS(payload,"callId")?:GETS(payload,"id");
   if(!callId)callId=from;
   id key=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%@|%@"),callId,from);
   if(_lastSignalKey&&((BOOL(*)(id,SEL,id))objc_msgSend)(_lastSignalKey,S("isEqualToString:"),key))return;
   if(M(_vc,"presentedViewController"))return; // retry next tick, unmarked
   BOOL video=EQ(type,"video")||BVAL(M1(sig,"objectForKey:",NS("video")))||
     (payload&&BVAL(M1(payload,"objectForKey:",NS("video"))))||EQ(GETS(sig,"media"),"video");
   _lastSignalKey=KEEP(key); _incomingFrom=KEEP(from);
   _incomingCallId=KEEP(callId); _incomingVideo=video; _incomingAlert=YES;
   id a=((id(*)(id,SEL,id,id,NSInteger))objc_msgSend)(C("UIAlertController"),
     S("alertControllerWithTitle:message:preferredStyle:"),
     video?NS("Incoming video call"):NS("Incoming call"),from,1);
   id dec=((id(*)(id,SEL,id,NSInteger,id))objc_msgSend)(C("UIAlertAction"),
     S("actionWithTitle:style:handler:"),NS("Decline"),1,
     (id)_Block_copy(^(id act){ [self declineCall]; }));
   id acc=((id(*)(id,SEL,id,NSInteger,id))objc_msgSend)(C("UIAlertAction"),
     S("actionWithTitle:style:handler:"),NS("Accept"),0,
     (id)_Block_copy(^(id act){ [self acceptCall]; }));
   M1(a,"addAction:",dec); M1(a,"addAction:",acc);
   ((void(*)(id,SEL,id,BOOL,id))objc_msgSend)(_vc,S("presentViewController:animated:completion:"),a,YES,nil);
   [self postNotif:((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("zc-call-%@"),callId)
     title:video?NS("Incoming video call"):NS("Incoming call")
     body:((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%@ is calling on ZChat"),from)];
   [self startRing:YES];
   return; }
 if(!found&&!_incomingAlert)_lastSignalKey=nil; }
// ---- Local notifications + badge (UNUserNotificationCenter, dlopen'd) ----
// Real local notifications only. No APNs entitlement/server push exists, so
// a fully closed/suspended app receives nothing until reopened - stated in UI.
- (void)setBadge:(NSInteger)n{ if(n<0)n=0; _badge=n;
 @try{ ((void(*)(id,SEL,NSInteger))objc_msgSend)(M(C("UIApplication"),"sharedApplication"),
  S("setApplicationIconBadgeNumber:"),n); }@catch(id ex){}
 if(_tabbar){ id it0=AT(M(_tabbar,"items"),0);
  if(it0)SET(it0,"setBadgeValue:",n>0?((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("%ld"),(long)n):nil); } }
- (id)notifCenter{ dlopen("/System/Library/Frameworks/UserNotifications.framework/UserNotifications",2);
 id cls=C("UNUserNotificationCenter"); if(!cls)return nil;
 return M(cls,"currentNotificationCenter"); }
- (void)setupNotifications{ @try{ id center=[self notifCenter]; if(!center)return;
  SET(center,"setDelegate:",(id)self);
  // UNAuthorizationOptions badge|sound|alert = 1|2|4
  ((void(*)(id,SEL,NSUInteger,id))objc_msgSend)(center,
   S("requestAuthorizationWithOptions:completionHandler:"),(NSUInteger)7,
   (id)_Block_copy(^(BOOL granted,id err){}));
 }@catch(id ex){} }
- (void)enableNotifs{ HAPTIC(); [self setupNotifications];
 [self alert:NS("If iOS asked, tap Allow. Then background ZChat and have someone message/call you within ~30 seconds to test. Fully closed ZChat cannot receive alerts (no APNs).")]; }
- (void)postNotif:(id)ident title:(id)title body:(id)body{ @try{
  id center=[self notifCenter]; if(!center)return;
  SET(center,"setDelegate:",(id)self);
  id content=M(M(C("UNMutableNotificationContent"),"alloc"),"init"); if(!content)return;
  SET(content,"setTitle:",STR(title)); SET(content,"setBody:",STR(body));
  SET(content,"setThreadIdentifier:",NS("zchat"));
  id snd=M(C("UNNotificationSound"),"defaultSound"); if(snd)SET(content,"setSound:",snd);
  if(_badge>0)SET(content,"setBadge:",((id(*)(id,SEL,NSInteger))objc_msgSend)(C("NSNumber"),S("numberWithInteger:"),_badge));
  id req=((id(*)(id,SEL,id,id,id))objc_msgSend)(C("UNNotificationRequest"),
   S("requestWithIdentifier:content:trigger:"),ident,content,nil);
  if(req)((void(*)(id,SEL,id,id))objc_msgSend)(center,
   S("addNotificationRequest:withCompletionHandler:"),req,nil);
 }@catch(id ex){} }
// Foreground presentation: banner+list+sound+badge (16|8|2|1) for messages
// we posted because that chat is not on screen; call already has alert+ring.
- (void)userNotificationCenter:(id)center willPresentNotification:(id)note
    withCompletionHandler:(void(^)(NSUInteger))handler{
 id ident=note?M(M(note,"request"),"identifier"):nil;
 BOOL isCall=ident&&((BOOL(*)(id,SEL,id))objc_msgSend)(STR(ident),S("hasPrefix:"),NS("zc-call-"));
 if(handler)handler(isCall&&!_inBackground?(NSUInteger)1:(NSUInteger)27); }
- (void)userNotificationCenter:(id)center didReceiveNotificationResponse:(id)resp
    withCompletionHandler:(void(^)(void))handler{
 id ident=resp?M(M(M(resp,"notification"),"request"),"identifier"):nil;
 [self setBadge:0];
 if(ident&&((BOOL(*)(id,SEL,id))objc_msgSend)(STR(ident),S("hasPrefix:"),NS("zc-call-"))){
   if(!_incomingAlert)[self checkSignal]; }
 else if(_token){ // open that chat if we can find it in cache, else Chats
   id cid=nil;
   if(ident&&((BOOL(*)(id,SEL,id))objc_msgSend)(STR(ident),S("hasPrefix:"),NS("zc-msg-")))
     cid=((id(*)(id,SEL,NSUInteger))objc_msgSend)(STR(ident),S("substringFromIndex:"),(NSUInteger)7);
   id cached=JSONPARSE(DEF(NS("zc_chats"))); BOOL opened=NO;
   for(NSInteger i=0;cid&&i<COUNT(cached);i++){ id c=DICT(AT(cached,i)); if(!c)continue;
     if(EQ(GETS(c,"id"),((const char*(*)(id,SEL))objc_msgSend)(cid,S("UTF8String")))){
       id other=DICT(M1(c,"objectForKey:",NS("other")));
       _conv=KEEP(M1(c,"objectForKey:",NS("id")));
       _other=KEEP(STR(other?M1(other,"objectForKey:",NS("username")):nil));
       [self room:STR(other?M1(other,"objectForKey:",NS("displayName")):nil)];
       opened=YES; break; } }
   if(!opened)[self home]; }
 if(handler)handler(); }
// New-message detection from the conversations scan: key = conv|ts|from|text.
// First scan is a silent baseline (plus badge for anything newer than the
// last time the app was active); later changes notify unless that exact
// chat (or the chats list, foreground) is already on screen.
- (void)detectNewMessages:(id)list{ if(!ISCLASS(list,"NSArray"))return;
 if(!_seenLast)_seenLast=KEEP(M(C("NSMutableDictionary"),"dictionary"));
 id myName=_me?GETS(_me,"username"):nil;
 double lastActive=0; id la=DEF(NS("zc_last_active"));
 if(ISCLASS(la,"NSNumber"))lastActive=((double(*)(id,SEL))objc_msgSend)(la,S("doubleValue"));
 for(NSInteger i=0;i<COUNT(list);i++){ id c=DICT(AT(list,i)); if(!c)continue;
  id cid=GETS(c,"id"); id last=DICT(M1(c,"objectForKey:",NS("last")));
  if(!cid||!last)continue;
  id from=GETS(last,"from"); id text=GETS(last,"text")?:NS("");
  id ts=GETS(last,"ts")?:NS("0");
  id key=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),
   NS("%@|%@|%@|%@"),cid,ts,from?:NS(""),text);
  id prev=M1(_seenLast,"objectForKey:",cid);
  if(prev&&((BOOL(*)(id,SEL,id))objc_msgSend)(prev,S("isEqualToString:"),key))continue;
  ((void(*)(id,SEL,id,id))objc_msgSend)(_seenLast,S("setObject:forKey:"),key,cid);
  BOOL mine=myName&&from&&EQ(from,((const char*(*)(id,SEL))objc_msgSend)(myName,S("UTF8String")));
  if(mine||!from)continue;
  if(!_seenInit){ // baseline: badge only for messages since last active
    double tsd=((double(*)(id,SEL))objc_msgSend)(ts,S("doubleValue"));
    if(lastActive>0&&tsd>lastActive)[self setBadge:_badge+1];
    continue; }
  BOOL viewing=_screen==2&&_conv&&EQ(cid,((const char*(*)(id,SEL))objc_msgSend)(STR(_conv),S("UTF8String")));
  BOOL listVisible=_screen==1&&!_inBackground;
  if(viewing||listVisible)continue;
  [self setBadge:_badge+1];
  id other=DICT(M1(c,"objectForKey:",NS("other")));
  id name=other?STR(M1(other,"objectForKey:",NS("displayName"))):from;
  [self postNotif:((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),NS("zc-msg-%@"),cid)
    title:name body:text]; }
 _seenInit=YES; }
- (void)acceptCall{ _incomingAlert=NO; if(_incomingFrom)_other=KEEP(_incomingFrom);
 [self openCall:_incomingVideo answer:_incomingCallId]; }
- (void)declineCall{ [self stopRing]; _incomingAlert=NO; if(!_incomingFrom)return;
 id body=M(C("NSMutableDictionary"),"dictionary");
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),_incomingFrom,NS("to"));
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),NS("decline"),NS("type"));
 if(_incomingCallId)((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),_incomingCallId,NS("callId"));
 [self api:NS("/api/signal") method:NS("POST") body:body done:^(id j,id e){
   if(e)[self say:e]; }]; }

// Synthesized original ringtone/ringback (no copyrighted audio): generated
// WAV sine arpeggio played looped via AVAudioPlayer (AVFoundation dlopen).
- (id)ringWav:(BOOL)incoming{
 int rate=22050; double dur=incoming?2.4:3.0; int n=(int)(rate*dur);
 id data=((id(*)(id,SEL,NSUInteger))objc_msgSend)(C("NSMutableData"),S("dataWithLength:"),(NSUInteger)(44+n*2));
 unsigned char *b=(unsigned char*)((void*(*)(id,SEL))objc_msgSend)(data,S("mutableBytes"));
 if(!b)return nil;
 // WAV header
 const char *riff="RIFF"; for(int i=0;i<4;i++)b[i]=riff[i];
 unsigned int sz=36+n*2; b[4]=sz;b[5]=sz>>8;b[6]=sz>>16;b[7]=sz>>24;
 const char *wave="WAVEfmt "; for(int i=0;i<8;i++)b[8+i]=wave[i];
 b[16]=16;b[20]=1;b[22]=1; b[24]=rate;b[25]=rate>>8;b[26]=rate>>16;b[27]=rate>>24;
 unsigned int br=rate*2; b[28]=br;b[29]=br>>8;b[30]=br>>16;b[31]=br>>24; b[32]=2;b[34]=16;
 const char *dstr="data"; for(int i=0;i<4;i++)b[36+i]=dstr[i];
 unsigned int ds=n*2; b[40]=ds;b[41]=ds>>8;b[42]=ds>>16;b[43]=ds>>24;
 double notesIn[6]={880,1108.7,1318.5,1760,1318.5,1108.7}; // A major arp, FaceTime-like feel
 for(int i=0;i<n;i++){ double t=(double)i/rate; double v=0;
  if(incoming){ int idx=((int)(t/0.4))%6; double lt=t-((int)(t/0.4))*0.4;
    double env=lt<0.02?lt/0.02:(1.0-lt/0.4*0.7);
    double f=notesIn[idx];
    v=env*(0.55*sin(6.2831853*f*t)+0.2*sin(6.2831853*f*2*t)); }
  else { // ringback: classic double beep 440+480, 1s on 2s off feel
    if(t<1.0){ double env=t<0.03?t/0.03:(t>0.9?(1.0-t)/0.1:1.0);
      v=env*0.35*(sin(6.2831853*440*t)+sin(6.2831853*480*t)); } }
  if(v>1)v=1; if(v<-1)v=-1; short sm=(short)(v*12000);
  b[44+i*2]=sm&0xff; b[45+i*2]=(sm>>8)&0xff; }
 return data; }
- (void)startRing:(BOOL)incoming{ [self stopRing];
 @try{ dlopen("/System/Library/Frameworks/AVFoundation.framework/AVFoundation",2);
  id sess=M(C("AVAudioSession"),"sharedInstance");
  if(sess){ ((BOOL(*)(id,SEL,id,void*))objc_msgSend)(sess,S("setCategory:error:"),NS("AVAudioSessionCategoryPlayback"),(void*)0);
   ((BOOL(*)(id,SEL,BOOL,void*))objc_msgSend)(sess,S("setActive:error:"),YES,(void*)0); }
  id cls=C("AVAudioPlayer"); if(!cls)return;
  id player=((id(*)(id,SEL,id,void*))objc_msgSend)(M(cls,"alloc"),S("initWithData:error:"),[self ringWav:incoming],(void*)0);
  if(!player)return; _ringPlayer=KEEP(player);
  SETI(player,"setNumberOfLoops:",-1); SETF(player,"setVolume:",0.9);
  M(player,"prepareToPlay"); M(player,"play");
  if(incoming){ void *h=dlopen("/System/Library/Frameworks/AudioToolbox.framework/AudioToolbox",2);
    if(h){ typedef void (*VibFn)(unsigned int); extern void *dlsym(void*,const char*);
      VibFn vib=(VibFn)dlsym(h,"AudioServicesPlaySystemSound");
      if(vib)vib(4095); } }
 }@catch(id ex){} }
- (void)stopRing{ if(_ringPlayer){ @try{M(_ringPlayer,"stop");}@catch(id ex){} _ringPlayer=nil; } }
// Real call media: on-demand WKWebView (WebKit dlopen'd here only, never at
// launch) running the web client's WebRTC. Hash contract:
// #token=<t>&autocall=<other>&video=0/1  or  #token=<t>&answer=<callId>
- (void)openCall:(BOOL)video answer:(id)callId{ if(_callView)return; if(!callId)[self startRing:NO]; else [self stopRing];
 if(!_token){[self alert:NS("Login first, then call.")];return;}
 if(!callId&&(!_other||((NSInteger(*)(id,SEL))objc_msgSend)(STR(_other),S("length"))==0)){
   [self alert:NS("Open a chat first, then tap Call or Video.")];return;}
 ((void(*)(id,SEL,BOOL))objc_msgSend)([self zcView],S("endEditing:"),YES);
 id base=DEF(NS("zc_server"));
 if(!base||((NSInteger(*)(id,SEL))objc_msgSend)(base,S("length"))==0)
   base=NS("https://zchat-real.taym-ztr.workers.dev");
 while(((BOOL(*)(id,SEL,id))objc_msgSend)(base,S("hasSuffix:"),NS("/")))
   base=((id(*)(id,SEL,NSUInteger))objc_msgSend)(base,S("substringToIndex:"),
     (NSUInteger)(((NSInteger(*)(id,SEL))objc_msgSend)(base,S("length"))-1));
 id urlStr=callId
   ? ((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),
       NS("%@/#token=%@&answer=%@"),base,ENC(_token),ENC(callId))
   : ((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),
       NS("%@/#token=%@&autocall=%@&video=%@"),base,ENC(_token),ENC(_other),video?NS("1"):NS("0"));
 id fail=((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),
   NS("Call screen could not open on this iPhone. Open ZChat in Safari, sign in, and call from there:\n%@"),base);
 void *h=dlopen("/System/Library/Frameworks/WebKit.framework/WebKit",2);
 if(!h||!objc_getClass("WKWebView")){[self alert:fail];return;}
 CGRect b=[self bounds]; id overlay=nil; id web=nil;
 @try{
  id cfg=M(M(C("WKWebViewConfiguration"),"alloc"),"init");
  if(cfg){ SETB(cfg,"setAllowsInlineMediaPlayback:",YES);
    SETI(cfg,"setMediaTypesRequiringUserActionForPlayback:",0); }
  web=M(C("WKWebView"),"alloc");
  web=cfg?((id(*)(id,SEL,CGRect,id))objc_msgSend)(web,S("initWithFrame:configuration:"),
        R(0,96,b.size.width,b.size.height-96),cfg)
       :((id(*)(id,SEL,CGRect))objc_msgSend)(web,S("initWithFrame:"),
        R(0,96,b.size.width,b.size.height-96));
  if(!web){[self alert:fail];return;}
  SET(web,"setUIDelegate:",(id)self);
  overlay=NEW("UIView",R(0,0,b.size.width,b.size.height));
  SET(overlay,"setBackgroundColor:",COLOR(.05,.05,.07,1));
  id title=callId?NS("Incoming call")
    :((id(*)(id,SEL,id,...))objc_msgSend)(C("NSString"),S("stringWithFormat:"),
       NS("%@ %@"),video?NS("Video call"):NS("Voice call"),STR(_other));
  LABEL(overlay,R(20,44,b.size.width-140,44),title,20,YES,COLOR(1,1,1,1));
  BUTTON(overlay,R(b.size.width-110,44,90,44),NS("Close"),self,S("closeCall"),NO);
  M1(overlay,"addSubview:",web);
  M1([self zcView],"addSubview:",overlay); POP(overlay);
  _callView=KEEP(overlay); _webView=KEEP(web);
  id url=M1(C("NSURL"),"URLWithString:",urlStr);
  if(!url){ M(overlay,"removeFromSuperview"); _callView=nil; _webView=nil;
    [self alert:fail]; return; }
  M1(web,"loadRequest:",M1(C("NSURLRequest"),"requestWithURL:",url));
 }@catch(id ex){
  if(overlay)M(overlay,"removeFromSuperview");
  _callView=nil; _webView=nil; [self alert:fail]; } }
- (void)closeCall{ [self stopRing]; if(_webView){ M(_webView,"stopLoading");
   @try{ M1(_webView,"loadRequest:",M1(C("NSURLRequest"),"requestWithURL:",
     M1(C("NSURL"),"URLWithString:",NS("about:blank")))); }@catch(id ex){} }
 if(_callView)M(_callView,"removeFromSuperview");
 _callView=nil; _webView=nil;
 if(_screen==2)[self loadMsgs]; else if(_screen==1)[self loadChats]; }
// User already tapped Call/Video/Accept: grant mic/camera to our own server page.
- (void)webView:(id)wv requestMediaCapturePermissionForOrigin:(id)origin
    initiatedByFrame:(id)frame type:(NSInteger)type
    decisionHandler:(void(^)(NSInteger))handler{ if(handler)handler(1); }
@end

int main(int argc,char*argv[]){
 return UIApplicationMain(argc,argv,nil,NS("ZDelegate"));
}
