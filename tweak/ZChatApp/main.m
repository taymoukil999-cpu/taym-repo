
// ZChat 1.0.9 QR/tab crash fix: deferred tab handling, distinct QR/Calls/You screens,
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
static void POP(id v){ (void)v; } // animations removed: lagged 6s Plus

// NO ivars here: declared UIViewController size != real UIKit size, ivars
// would land on top of UIViewController internal state and crash launch.
static id _server,_display,_user,_pass,_search,_text,_status,_content,_tabbar;
static id _token,_me,_conv,_other; static BOOL _login; static NSInteger _screen;
static id _window,_vc,_selfRef; static BOOL _loadingChats,_loadingMsgs; static id _lastChatsJSON,_lastMsgsJSON; static id _table,_tableData; static NSInteger _tableMode; static NSInteger _tab,_pendingTab;
@interface ZDelegate : NSObject <UIApplicationDelegate>
@end
@implementation ZDelegate
- (id)zcView{ return M(_vc,"view"); }
- (CGRect)bounds{return ((CGRect(*)(id,SEL))objc_msgSend)([self zcView],S("bounds"));}
- (void)clear{ id subs=M([self zcView],"subviews"); NSInteger n=((NSInteger(*)(id,SEL))objc_msgSend)(subs,S("count"));
 for(NSInteger i=n-1;i>=0;i--) M(AT(subs,i),"removeFromSuperview"); }
- (void)chrome:(id)title{
 FLUSHPREFS(); _table=nil;
 CGRect b=[self bounds]; [self clear];
 SET([self zcView],"setBackgroundColor:",COLOR(.95,.95,.97,1));
 // real UINavigationBar
 id nav=NEW("UINavigationBar",R(0,0,b.size.width,96));
 SET(nav,"setBarTintColor:",COLOR(.98,.98,.99,1));
 SETB(nav,"setTranslucent:",NO);
 id item=((id(*)(id,SEL,id))objc_msgSend)(M(C("UINavigationItem"),"alloc"),S("initWithTitle:"),title);
 ((void(*)(id,SEL,id,BOOL))objc_msgSend)(nav,S("pushNavigationItem:animated:"),item,NO);
 M1([self zcView],"addSubview:",nav);
 _content=NEW("UIView",R(0,96,b.size.width,b.size.height-96-70));
 M1([self zcView],"addSubview:",_content);
 _status=LABEL([self zcView],R(20,b.size.height-104,b.size.width-40,28),NS(""),13,NO,COLOR(1,.23,.19,1));
 // real UITabBar
 id tab=NEW("UITabBar",R(0,b.size.height-70,b.size.width,70));
 SET(tab,"setBarTintColor:",COLOR(.98,.98,.99,1)); SETB(tab,"setTranslucent:",NO);
 SET(tab,"setDelegate:",(id)self); SET(tab,"setTintColor:",COLOR(0,.48,1,1));
 id items=M(C("NSMutableArray"),"array");
 const char *tabs[4]={"Chats","Calls","QR","You"};
 for(int i=0;i<4;i++){ id ti=((id(*)(id,SEL,id,id,NSInteger))objc_msgSend)(M(C("UITabBarItem"),"alloc"),S("initWithTitle:image:tag:"),NS(tabs[i]),nil,i);
   M1(items,"addObject:",ti); }
 ((void(*)(id,SEL,id,BOOL))objc_msgSend)(tab,S("setItems:animated:"),items,NO);
 NSInteger sel=_tab; if(sel<0||sel>3)sel=0; SET(tab,"setSelectedItem:",AT(items,sel));
 M1([self zcView],"addSubview:",tab);_tabbar=KEEP(tab); _content=KEEP(_content); _status=KEEP(_status);
}
- (void)tabBar:(id)tab didSelectItem:(id)item{
 // Never rebuild/remove the tab bar inside its own delegate callback:
 // that (plus dangling autoreleased JSON in statics) kicked users out.
 _pendingTab=item?((NSInteger(*)(id,SEL))objc_msgSend)(item,S("tag")):0;
 ((void(*)(id,SEL,SEL,id,double))objc_msgSend)((id)self,S("performSelector:withObject:afterDelay:"),S("handleTab"),nil,0.0); }
- (void)handleTab{ NSInteger t=_pendingTab; if(t<0||t>3)t=0;
 if(t==_tab&&_screen!=2&&_content)return;
 _tab=t;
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
 id d=DICT(AT(_tableData,row)); id tl=M(cell,"textLabel"); id dl=M(cell,"detailTextLabel");
 if(!d){ SET(tl,"setText:",NS("")); if(dl)SET(dl,"setText:",NS("")); return cell; }
 SETI(tl,"setNumberOfLines:",0); SET(tl,"setFont:",FONT(16,NO));
 if(_tableMode==1){ id other=DICT(M1(d,"objectForKey:",NS("other")));
   SET(tl,"setText:",STR(other?M1(other,"objectForKey:",NS("displayName")):nil));
   if(dl)SET(dl,"setText:",STR(other?M1(other,"objectForKey:",NS("username")):nil));
   SETI(cell,"setAccessoryType:",1); SET(cell,"setBackgroundColor:",COLOR(1,1,1,1));
   SET(tl,"setTextColor:",COLOR(0,0,0,1));
 } else {
   id from=STR(M1(d,"objectForKey:",NS("from")));
   BOOL mine=_me&&((BOOL(*)(id,SEL,id))objc_msgSend)(from,S("isEqualToString:"),STR(M1(_me,"objectForKey:",NS("username"))));
   SET(tl,"setText:",STR(M1(d,"objectForKey:",NS("text"))));
   if(dl)SET(dl,"setText:",mine?NS("You"):from);
   SETI(cell,"setAccessoryType:",0);
   SET(cell,"setBackgroundColor:",mine?COLOR(.85,.93,1,1):COLOR(1,1,1,1));
   SET(tl,"setTextColor:",COLOR(0,0,0,1));
 }
 return cell; }
- (void)tableView:(id)tv didSelectRowAtIndexPath:(id)ip{
 ((void(*)(id,SEL,id,BOOL))objc_msgSend)(tv,S("deselectRowAtIndexPath:animated:"),ip,NO);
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
 if(!_table){ _table=NEW("UITableView",R(0,y,b.size.width,b.size.height-96-70-y));
   SET(_table,"setDataSource:",(id)self); SET(_table,"setDelegate:",(id)self);
   SET(_table,"setBackgroundColor:",COLOR(.95,.95,.97,1));
   _table=KEEP(_table); M1(_content,"addSubview:",_table); }
 M(_table,"reloadData");
 if(mode==2&&COUNT(list)>0){ id ip=((id(*)(id,SEL,NSInteger,NSInteger))objc_msgSend)(C("NSIndexPath"),S("indexPathForRow:inSection:"),COUNT(list)-1,0);
   ((void(*)(id,SEL,id,NSInteger,BOOL))objc_msgSend)(_table,S("scrollToRowAtIndexPath:atScrollPosition:animated:"),ip,2,NO); } }
- (void)pressDown:(id)b{}
- (void)pressUp:(id)b{}
- (void)say:(id)t{ if(_status)SET(_status,"setText:",t); }
- (void)alert:(id)t{ id a=((id(*)(id,SEL,id,id,NSInteger))objc_msgSend)(C("UIAlertController"),S("alertControllerWithTitle:message:preferredStyle:"),NS("ZChat"),t,1);
 id ok=((id(*)(id,SEL,id,NSInteger,id))objc_msgSend)(C("UIAlertAction"),S("actionWithTitle:style:handler:"),NS("OK"),0,nil);
 M1(a,"addAction:",ok); ((void(*)(id,SEL,id,BOOL,id))objc_msgSend)(_vc,S("presentViewController:animated:completion:"),a,YES,nil); }
- (void)applicationWillResignActive:(id)app{ FLUSHPREFS(); }
- (void)applicationWillTerminate:(id)app{ FLUSHPREFS(); }
- (void)tabChats{ _tab=0; if(_token)[self home]; else [self auth]; }
- (void)tabCalls{ _tab=1; _screen=3; [self chrome:NS("Calls")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 LABEL(_content,R(20,20,w,34),NS("Calls"),24,YES,COLOR(0,0,0,1));
 LABEL(_content,R(20,64,w,90),NS("Open a chat, then tap Call or Video.\nReal ring signal is sent; voice/video media needs a WebRTC TURN server."),16,NO,COLOR(.3,.3,.35,1));
 BUTTON(_content,R(20,170,w,52),NS("Go to Chats"),self,S("tabChats"),YES); }
- (void)tabQR{ _tab=2; if(!_token){[self auth];return;} _screen=4; [self chrome:NS("QR")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 id qr=_me?STR(M1(_me,"objectForKey:",NS("qr"))):NS("");
 LABEL(_content,R(20,20,w,34),NS("My QR code"),24,YES,COLOR(0,0,0,1));
 LABEL(_content,R(20,64,w,40),qr,20,YES,COLOR(0,.48,1,1));
 LABEL(_content,R(20,112,w,70),NS("Share this code. To add someone, paste their zchat:username below."),16,NO,COLOR(.3,.3,.35,1));
 _search=FIELD(_content,R(20,196,w,50),NS("zchat:username"),NO);
 BUTTON(_content,R(20,260,w,52),NS("Add / Open chat"),self,S("doSearch"),YES); }
- (void)tabYou{ _tab=3; if(!_token){[self auth];return;} _screen=5; [self chrome:NS("You")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 id name=_me?STR(M1(_me,"objectForKey:",NS("displayName"))):NS("ZChat");
 id un=_me?STR(M1(_me,"objectForKey:",NS("username"))):NS("");
 LABEL(_content,R(20,20,w,36),name,26,YES,COLOR(0,0,0,1));
 LABEL(_content,R(20,62,w,30),un,17,NO,COLOR(.5,.5,.55,1));
 LABEL(_content,R(20,104,w,60),NS("Signed in. Login, contacts and chats are remembered on this iPhone."),16,NO,COLOR(.3,.3,.35,1));
 BUTTON(_content,R(20,180,w,52),NS("Logout"),self,S("doLogout"),NO); }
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
 if(DEF(NS("zc_token")))((void(*)(id,SEL,SEL,id,CGFloat))objc_msgSend)((id)self,S("performSelector:withObject:afterDelay:"),S("startApp"),nil,0.35);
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
   SETDEF(NS("zc_display"),M1(_me,"objectForKey:",NS("displayName"))); [self home]; }]; }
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
- (void)home{ _screen=1; _tab=0; _lastChatsJSON=nil; _loadingChats=NO; [self chrome:NS("Chats")]; CGRect b=[self bounds]; CGFloat w=b.size.width-40;
 id name=_me?STR(M1(_me,"objectForKey:",NS("displayName"))):NS("ZChat");
 id qr=_me?STR(M1(_me,"objectForKey:",NS("qr"))):NS("");
 LABEL(_content,R(20,12,w,30),name,20,YES,COLOR(0,0,0,1));
 LABEL(_content,R(20,44,w,26),qr,15,NO,COLOR(.5,.5,.55,1));
 _search=FIELD(_content,R(20,80,w-96,48),NS("Search username / zchat:code"),NO);
 BUTTON(_content,R(w-66,80,86,48),NS("Search"),self,S("doSearch"),YES);
 BUTTON(_content,R(20,140,110,44),NS("Logout"),self,S("doLogout"),NO);
 LABEL(_content,R(20,196,w,28),NS("Conversations"),18,YES,COLOR(0,0,0,1));
 [self loadChats];
}
- (void)doLogout{ _token=nil;_me=nil;SETDEF(NS("zc_token"),nil);SETDEF(NS("zc_me"),nil);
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
- (void)loadChats{ if(_loadingChats)return; _loadingChats=YES;
 id cachedStr=DEF(NS("zc_chats")); id cached=JSONPARSE(cachedStr);
 if(cached&&!_lastChatsJSON){_lastChatsJSON=KEEP(cachedStr);[self renderChats:cached];}
 [self api:NS("/api/conversations") method:NS("GET") body:nil done:^(id j,id e){ _loadingChats=NO;
 if(e||_screen!=1){ if(e&&!cached)[self say:e]; return; }
 id list=M1(j,"objectForKey:",NS("conversations")); id js=JSONSTR(list);
 if(_lastChatsJSON&&js&&((BOOL(*)(id,SEL,id))objc_msgSend)(_lastChatsJSON,S("isEqualToString:"),js))return;
 _lastChatsJSON=KEEP(js); SETDEF(NS("zc_chats"),js); [self renderChats:list]; }]; }
- (void)openChat:(id)sender{ _other=M(sender,"accessibilityValue"); _conv=M(sender,"accessibilityHint");
 id title=((id(*)(id,SEL,NSUInteger))objc_msgSend)(sender,S("titleForState:"),0); [self room:title]; }
- (void)room:(id)name{ _screen=2; _tab=0; name=STR(name); _lastMsgsJSON=nil; _loadingMsgs=NO; [self chrome:name?:NS("Chat")]; CGRect b=[self bounds];
 BUTTON(_content,R(20,8,70,40),NS("Back"),self,S("tabChats"),NO);
 BUTTON(_content,R(b.size.width-190,8,80,40),NS("Call"),self,S("ringCall"),NO);
 BUTTON(_content,R(b.size.width-100,8,80,40),NS("Video"),self,S("ringVideo"),NO);
 _text=FIELD([self zcView],R(12,b.size.height-128,b.size.width-84,48),NS("Message"),NO);
 ROUND(_text,24);
 BUTTON([self zcView],R(b.size.width-64,b.size.height-128,52,48),NS("↑"),self,S("doSend"),YES);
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
  _lastMsgsJSON=KEEP(js); SETDEF(key,js); [self renderMsgs:list]; }]; }
- (void)doSend{ if(!_conv)return; id t=M(_text,"text"); if(!t||((NSInteger(*)(id,SEL))objc_msgSend)(t,S("length"))==0)return;
 SET(_text,"setText:",NS("")); id body=M(C("NSMutableDictionary"),"dictionary");
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),_conv,NS("conv"));
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),t,NS("text"));
 [self api:NS("/api/messages") method:NS("POST") body:body done:^(id j,id e){ if(e)[self say:e]; else [self loadMsgs]; }]; }
- (void)ring:(id)type{ if(!_other||((NSInteger(*)(id,SEL))objc_msgSend)(STR(_other),S("length"))==0)return; id body=M(C("NSMutableDictionary"),"dictionary");
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),_other,NS("to"));
 ((void(*)(id,SEL,id,id))objc_msgSend)(body,S("setObject:forKey:"),type,NS("type"));
 [self api:NS("/api/signal") method:NS("POST") body:body done:^(id j,id e){
   [self alert:e?:NS("Ringing... real signal sent; voice/video media needs WebRTC TURN.")]; }]; }
- (void)ringCall{ [self ring:NS("call")]; }
- (void)ringVideo{ [self ring:NS("video")]; }
@end

int main(int argc,char*argv[]){
 return UIApplicationMain(argc,argv,nil,NS("ZDelegate"));
}
