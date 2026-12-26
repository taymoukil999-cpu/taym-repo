// ZIconFix 1.0.0 by taym / ZTR — icon cache rescue app (jailbreak deb).
// TrollTools iconcache broke TrollStore share/open + hold-app menu.
// Big buttons: uicache -a, Refresh TrollStore registrations, Open TrollStore,
// Respring (confirm), Open Sileo, status log. posix_spawn, guarded paths.
// Fake-header-safe: no UIViewController subclass, delegate actions, statics.
typedef signed char BOOL; typedef long NSInteger; typedef unsigned long NSUInteger; typedef double CGFloat;
typedef struct { CGFloat x,y; } CGPoint; typedef struct { CGFloat width,height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
#define NULL ((void*)0)
typedef struct objc_class *Class; typedef struct objc_selector *SEL;
SEL sel_registerName(const char*); Class objc_getClass(const char*);
id objc_msgSend(id, SEL, ...);
int UIApplicationMain(int,char**,id,id);
void *dlsym(void*,const char*); void *dlopen(const char*,int);
typedef int pid_t;
// libc via dlsym (stub libSystem lacks these symbols)
static void* RSYM(const char*n){ return dlsym((void*)-2,n); }
static int access(const char*p,int m){ static int(*fn)(const char*,int); if(!fn)fn=(int(*)(const char*,int))RSYM("access"); return fn?fn(p,m):-1; }
static int getuid(void){ static int(*fn)(void); if(!fn)fn=(int(*)(void))RSYM("getuid"); return fn?fn():-1; }
static int pipe2(int*f){ static int(*fn)(int*); if(!fn)fn=(int(*)(int*))RSYM("pipe"); return fn?fn(f):-1; }
static long read2(int f,void*b,unsigned long n){ static long(*fn)(int,void*,unsigned long); if(!fn)fn=(long(*)(int,void*,unsigned long))RSYM("read"); return fn?fn(f,b,n):-1; }
static int close2(int f){ static int(*fn)(int); if(!fn)fn=(int(*)(int))RSYM("close"); return fn?fn(f):-1; }
static int waitpid2(pid_t p,int*st,int o){ static int(*fn)(pid_t,int*,int); if(!fn)fn=(int(*)(pid_t,int*,int))RSYM("waitpid"); return fn?fn(p,st,o):-1; }
static char* strrchr2(const char*s,int c){ static char*(*fn)(const char*,int); if(!fn)fn=(char*(*)(const char*,int))RSYM("strrchr"); return fn?fn(s,c):NULL; }
int snprintf(char*,unsigned long,const char*,...);
char* strstr(const char*,const char*);

@protocol UIApplicationDelegate @end
@interface NSObject { Class isa; } + (id)alloc; + (Class)class; - (id)init; @end
static SEL S(const char*n){return sel_registerName(n);}
static id C(const char*n){return (id)objc_getClass(n);}
static id M(id o,const char*n){return o?((id(*)(id,SEL))objc_msgSend)(o,S(n)):nil;}
static id M1(id o,const char*n,id a){return o?((id(*)(id,SEL,id))objc_msgSend)(o,S(n),a):nil;}
static id NS(const char*s){return ((id(*)(id,SEL,const char*))objc_msgSend)(C("NSString"),S("stringWithUTF8String:"),s);}
static const char* UTF(id s){return s?((const char*(*)(id,SEL))objc_msgSend)(s,S("UTF8String")):"";}
static CGRect R(CGFloat x,CGFloat y,CGFloat w,CGFloat h){CGRect r={{x,y},{w,h}};return r;}
static id NEW(const char*cls,CGRect f){id o=M(C(cls),"alloc");return ((id(*)(id,SEL,CGRect))objc_msgSend)(o,S("initWithFrame:"),f);}
static void SET(id o,const char*n,id v){if(o)((void(*)(id,SEL,id))objc_msgSend)(o,S(n),v);}
static void SETI(id o,const char*n,NSInteger v){if(o)((void(*)(id,SEL,NSInteger))objc_msgSend)(o,S(n),v);}
static void SETB(id o,const char*n,BOOL v){if(o)((void(*)(id,SEL,BOOL))objc_msgSend)(o,S(n),v);}
static void SETF(id o,const char*n,CGFloat v){if(o)((void(*)(id,SEL,CGFloat))objc_msgSend)(o,S(n),v);}
static id COLOR(CGFloat r,CGFloat g,CGFloat b,CGFloat a){return ((id(*)(id,SEL,CGFloat,CGFloat,CGFloat,CGFloat))objc_msgSend)(C("UIColor"),S("colorWithRed:green:blue:alpha:"),r,g,b,a);}
static id SYSCOL(const char*n){id c=M(C("UIColor"),n);return c?c:COLOR(.5,.5,.5,1);}
static id FONT(CGFloat s,BOOL bold){return ((id(*)(id,SEL,CGFloat,CGFloat))objc_msgSend)(C("UIFont"),S("systemFontOfSize:weight:"),s,bold?0.4:0);}
static id KEEP(id o){if(o)((id(*)(id,SEL))objc_msgSend)(o,S("retain"));return o;}
static void ADD(id parent,id child){if(parent&&child)((void(*)(id,SEL,id))objc_msgSend)(parent,S("addSubview:"),child);}
static void ROUND(id v,CGFloat r){id l=M(v,"layer");SETF(l,"setCornerRadius:",r);SETB(l,"setMasksToBounds:",YES);}

static id _win,_vc,_root,_log,_status;
static BOOL _busy;

static void logLine(id s){
  if(!_log)return;
  id cur=M(_log,"text"); if(!cur)cur=NS("");
  id nl=M1(cur,"stringByAppendingString:",M1(s,"stringByAppendingString:",NS("\n")));
  SET(_log,"setText:",nl);
  // scroll to bottom
  NSInteger len=((NSInteger(*)(id,SEL))objc_msgSend)(nl,S("length"));
  if(len>0){ typedef struct{NSUInteger loc,len;} NSRange; NSRange rg={(NSUInteger)(len-1),1};
    ((void(*)(id,SEL,NSRange))objc_msgSend)(_log,S("scrollRangeToVisible:"),rg); }
}
static void setStatus(id s){ if(_status)SET(_status,"setText:",s); }

// Run argv[0] capturing output; returns exit code, -1 spawn fail. Background-safe.
static int runCmd(char *const argv[], id *outText){
  int fds[2]; if(pipe2(fds)!=0)return -1;
  // posix_spawn_file_actions via runtime: use simple approach, dup in child not
  // available without file_actions struct; instead redirect through shell-free
  // spawn and read pipe only if we set actions. Build actions with libc fns:
  int (*fa_init)(void*)=(int(*)(void*))RSYM("posix_spawn_file_actions_init");
  int (*fa_dup2)(void*,int,int)=(int(*)(void*,int,int))RSYM("posix_spawn_file_actions_adddup2");
  int (*fa_close)(void*,int)=(int(*)(void*,int))RSYM("posix_spawn_file_actions_addclose");
  int (*fa_destroy)(void*)=(int(*)(void*))RSYM("posix_spawn_file_actions_destroy");
  int (*spawn_fn)(pid_t*,const char*,const void*,const void*,char*const*,char*const*)=
    (int(*)(pid_t*,const char*,const void*,const void*,char*const*,char*const*))RSYM("posix_spawn");
  char ***environ_p=(char***)RSYM("environ");
  if(!fa_init||!spawn_fn){ close2(fds[0]); close2(fds[1]); return -1; }
  char actions[256]; for(int i=0;i<256;i++)actions[i]=0;
  fa_init(actions);
  fa_dup2(actions,fds[1],1);
  fa_dup2(actions,fds[1],2);
  fa_close(actions,fds[0]);
  fa_close(actions,fds[1]);
  pid_t pid=0;
  int rc=spawn_fn(&pid,argv[0],actions,NULL,argv,environ_p?*environ_p:NULL);
  fa_destroy(actions);
  close2(fds[1]);
  if(rc!=0){ close2(fds[0]); return -1; }
  char buf[4096]; long n; id acc=NS("");
  while((n=read2(fds[0],buf,sizeof(buf)-1))>0){ buf[n]=0; acc=M1(acc,"stringByAppendingString:",NS(buf)); }
  close2(fds[0]);
  int st=0; waitpid2(pid,&st,0);
  if(outText)*outText=acc;
  return (st>>8)&0xff;
}
static const char* firstExisting(const char**paths,int count){
  for(int i=0;i<count;i++) if(access(paths[i],0)==0) return paths[i];
  return NULL;
}


static const char* findTool(const char*name){
  static char buf[256];
  const char*dirs[]={"/var/jb/usr/bin/","/usr/bin/","/var/jb/bin/","/bin/"};
  for(int i=0;i<4;i++){ snprintf(buf,sizeof(buf),"%s%s",dirs[i],name); if(access(buf,0)==0)return buf; }
  return NULL;
}
static int spawnTool(const char*name,char*a1,char*a2,char*a3){
  const char*t=findTool(name); if(!t)return -99;
  char *argv[5]; int n=0; argv[n++]=(char*)t;
  if(a1)argv[n++]=a1; if(a2)argv[n++]=a2; if(a3)argv[n++]=a3; argv[n]=NULL;
  id out=nil; return runCmd(argv,&out);
}
static BOOL existsP(const char*path){ return access(path,0)==0; }

@interface ZIconFixDelegate : NSObject <UIApplicationDelegate>
@end
@implementation ZIconFixDelegate
- (void)uiLog:(id)s{ logLine(s); }
- (void)uiStatus:(id)s{ setStatus(s); }
- (void)bgLog:(const char*)s{
  ((void(*)(id,SEL,SEL,id,BOOL))objc_msgSend)((id)self,S("performSelectorOnMainThread:withObject:waitUntilDone:"),
    S("uiLog:"),NS(s),NO);
}
- (void)bgStatus:(const char*)s{
  ((void(*)(id,SEL,SEL,id,BOOL))objc_msgSend)((id)self,S("performSelectorOnMainThread:withObject:waitUntilDone:"),
    S("uiStatus:"),NS(s),NO);
}
// job: NSNumber-ish via NSString code
- (void)runJob:(id)codeObj{
  const char*code=UTF(codeObj);
  char line[1024];
  if(code[0]=='u'){ // uicache -a
    const char*paths[]={"/var/jb/usr/bin/uicache","/usr/bin/uicache","/var/jb/bin/uicache","/bin/uicache"};
    const char*uic=firstExisting(paths,4);
    if(!uic){ [self bgLog:"uicache binary NOT found. Install uicache from Sileo (Procursus) then retry."]; }
    else{
      snprintf(line,sizeof(line),"Running %s -a ... (can take 30-60s, wait)",uic); [self bgLog:line];
      char *argv[]={(char*)uic,(char*)"-a",NULL}; id out=nil;
      int rc=runCmd(argv,&out);
      if(out&&((NSInteger(*)(id,SEL))objc_msgSend)(out,S("length"))>0)
        ((void(*)(id,SEL,SEL,id,BOOL))objc_msgSend)((id)self,S("performSelectorOnMainThread:withObject:waitUntilDone:"),S("uiLog:"),out,NO);
      snprintf(line,sizeof(line),"uicache -a done, exit %d. Now tap Respring.",rc); [self bgLog:line];
      [self bgStatus:"uicache done. Respring next."];
    }
  } else if(code[0]=='t'){ // refresh TrollStore registrations
    const char*paths[]={"/var/jb/usr/bin/uicache","/usr/bin/uicache","/var/jb/bin/uicache"};
    const char*uic=firstExisting(paths,3);
    const char*apps[]={"/Applications/TrollStore.app","/var/jb/Applications/TrollStore.app",
      "/Applications/TrollStorePersistenceHelper.app","/var/jb/Applications/TrollStorePersistenceHelper.app"};
    if(!uic){ [self bgLog:"uicache binary NOT found. Install uicache from Sileo first."]; }
    else{
      int done=0;
      for(int i=0;i<4;i++){
        if(access(apps[i],0)!=0)continue;
        snprintf(line,sizeof(line),"Refreshing %s ...",apps[i]); [self bgLog:line];
        char *argv[]={(char*)uic,(char*)"-p",(char*)apps[i],NULL}; id out=nil;
        int rc=runCmd(argv,&out);
        snprintf(line,sizeof(line),"  exit %d",rc); [self bgLog:line]; done++;
      }
      if(!done)[self bgLog:"TrollStore.app not found in /Applications or /var/jb/Applications. Reinstall TrollStore via Dopamine/Sileo helper."];
      else{ [self bgLog:"TrollStore registration refreshed. Respring, then test Share > TrollStore."]; [self bgStatus:"TrollStore refreshed. Respring next."]; }
    }
  } else if(code[0]=='f'){ // FIX EVERYTHING TrollTools damage
    [self bgLog:"=== FIX EVERYTHING start ==="];
    const char*uic=findTool("uicache");
    // 1. Backup folder
    spawnTool("mkdir",(char*)"-p",(char*)"/var/mobile/Library/ZIconFix-backup",NULL);
    [self bgLog:"[1/8] Backup folder ready: /var/mobile/Library/ZIconFix-backup"];
    // 2. TrollTools leftover prefs/opa: list, backup-move
    [self bgLog:"[2/8] Hunting TrollTools leftover prefs/opa files..."];
    id fm=M(C("NSFileManager"),"defaultManager");
    id prefsDir=NS("/var/mobile/Library/Preferences");
    id items=((id(*)(id,SEL,id,id*))objc_msgSend)(fm,S("contentsOfDirectoryAtPath:error:"),prefsDir,NULL);
    int moved=0;
    if(items){ NSInteger cnt=((NSInteger(*)(id,SEL))objc_msgSend)(items,S("count"));
      for(NSInteger i=0;i<cnt;i++){ id name=((id(*)(id,SEL,NSUInteger))objc_msgSend)(items,S("objectAtIndex:"),(NSUInteger)i);
        id low=M(name,"lowercaseString");
        BOOL hit=NO;
        const char*keys[]={"trolltools","opa","iconcache"};
        for(int k=0;k<3;k++){ typedef struct{NSUInteger loc,len;} NSR;
          NSR r=((NSR(*)(id,SEL,id))objc_msgSend)(low,S("rangeOfString:"),NS(keys[k]));
          if(r.loc!=(NSUInteger)-1)hit=YES; }
        if(hit){ char src[512],dst[512];
          snprintf(src,sizeof(src),"/var/mobile/Library/Preferences/%s",UTF(name));
          snprintf(dst,sizeof(dst),"/var/mobile/Library/ZIconFix-backup/%s",UTF(name));
          snprintf(line,sizeof(line),"  leftover found, backing up: %s",UTF(name)); [self bgLog:line];
          if(spawnTool("mv",src,dst,NULL)==0)moved++; } } }
    snprintf(line,sizeof(line),"  leftovers moved to backup: %d",moved); [self bgLog:line];
    // 3. Clear SpringBoard icon cache (backup first)
    [self bgLog:"[3/8] Clearing SpringBoard icon cache (backup first)..."];
    const char*iconFiles[]={
      "/var/mobile/Library/SpringBoard/IconState.plist",
      "/var/mobile/Library/SpringBoard/DesiredIconState.plist",
      "/var/mobile/Library/Caches/com.apple.iconservices",
      "/var/mobile/Library/Caches/com.apple.springboard"};
    for(int i=0;i<4;i++){ if(!existsP(iconFiles[i]))continue;
      char dst[512]; const char*base=strrchr2(iconFiles[i],'/');
      snprintf(dst,sizeof(dst),"/var/mobile/Library/ZIconFix-backup/%s",base?base+1:iconFiles[i]);
      spawnTool("cp",(char*)"-r",(char*)iconFiles[i],dst);
      int rc=spawnTool("rm",(char*)"-rf",(char*)iconFiles[i],NULL);
      snprintf(line,sizeof(line),"  backed up + cleared %s (exit %d). Home layout may reset.",iconFiles[i],rc);
      [self bgLog:line]; }
    // 4. Fix permissions/ownership mobile
    [self bgLog:"[4/8] Fixing permissions/ownership (mobile)..."];
    const char*ownDirs[]={"/var/mobile/Library/Caches","/var/mobile/Library/SpringBoard","/var/mobile/Library/Preferences"};
    for(int i=0;i<3;i++){ if(!existsP(ownDirs[i]))continue;
      int rc=spawnTool("chown",(char*)"-R",(char*)"mobile:mobile",(char*)ownDirs[i]);
      snprintf(line,sizeof(line),"  chown mobile %s exit %d",ownDirs[i],rc); [self bgLog:line]; }
    // 5. Restore gestalt backup if exists
    [self bgLog:"[5/8] Gestalt backup check..."];
    const char*gestaltBackup="/var/mobile/Library/ZKnife/gestalt-backup.plist";
    const char*gestaltCache="/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches/com.apple.MobileGestalt.plist";
    if(existsP(gestaltBackup)&&existsP(gestaltCache)){
      spawnTool("cp",(char*)gestaltCache,(char*)"/var/mobile/Library/ZIconFix-backup/gestalt-before-restore.plist",NULL);
      int rc=spawnTool("cp",(char*)gestaltBackup,(char*)gestaltCache,NULL);
      snprintf(line,sizeof(line),"  gestalt backup restored, exit %d",rc); [self bgLog:line];
    } else [self bgLog:"  no gestalt backup found, skipped (ok)."];
    // 6. Refresh all app registrations
    [self bgLog:"[6/8] Refreshing app registrations (TrollStore/TrollTools/Dopamine/Sileo/ZIconFix)..."];
    const char*apps[]={"/Applications/TrollStore.app","/var/jb/Applications/TrollStore.app",
      "/Applications/TrollTools.app","/var/jb/Applications/TrollTools.app",
      "/Applications/Dopamine.app","/var/jb/Applications/Dopamine.app",
      "/Applications/Sileo.app","/var/jb/Applications/Sileo.app",
      "/Applications/ZIconFix.app","/var/jb/Applications/ZIconFix.app",
      "/Applications/TrollStorePersistenceHelper.app","/var/jb/Applications/TrollStorePersistenceHelper.app"};
    if(uic){ for(int i=0;i<12;i++){ if(!existsP(apps[i]))continue;
        char *argv[]={(char*)uic,(char*)"-p",(char*)apps[i],NULL}; id out=nil;
        int rc=runCmd(argv,&out);
        snprintf(line,sizeof(line),"  %s exit %d",apps[i],rc); [self bgLog:line]; } }
    else [self bgLog:"  uicache missing, Sileo install uicache first."];
    // 7. uicache -a full rebuild
    [self bgLog:"[7/8] Rebuilding icon cache: uicache -a (30-60s, wait)..."];
    if(uic){ char *argv[]={(char*)uic,(char*)"-a",NULL}; id out=nil;
      int rc=runCmd(argv,&out);
      snprintf(line,sizeof(line),"  uicache -a exit %d",rc); [self bgLog:line]; }
    // 8. Respring
    [self bgLog:"[8/8] Respringing..."];
    [self bgStatus:"Fix Everything done. Respringing..."];
    const char*tool=findTool("sbreload");
    if(tool){ char *argv[]={(char*)tool,NULL}; id out=nil; runCmd(argv,&out); }
    else { const char*ka=findTool("killall");
      if(ka){ char *argv[]={(char*)ka,(char*)"-9",(char*)"SpringBoard",NULL}; id out=nil; runCmd(argv,&out); } }
    [self bgLog:"=== FIX EVERYTHING done ==="];
  } else if(code[0]=='r'){ // respring
    [self bgLog:"Respringing (restart SpringBoard)..."];
    const char*paths[]={"/var/jb/usr/bin/sbreload","/usr/bin/sbreload","/var/jb/usr/bin/killall","/usr/bin/killall","/bin/killall"};
    const char*tool=firstExisting(paths,5);
    if(!tool){ [self bgLog:"sbreload/killall not found. Respring from Sileo queue or tweak settings."]; }
    else{
      BOOL isReload=(tool[0]=='/'&&strstr(tool,"sbreload")!=NULL);
      char *argv1[]={(char*)tool,NULL};
      char *argv2[]={(char*)tool,(char*)"-9",(char*)"SpringBoard",NULL};
      id out=nil; int rc=runCmd(isReload?argv1:argv2,&out);
      snprintf(line,sizeof(line),"Respring command exit %d",rc); [self bgLog:line];
    }
  }
  _busy=NO;
}
- (void)startJob:(const char*)code{
  if(_busy){ logLine(NS("Wait bro, previous job still running...")); return; }
  _busy=YES;
  ((void(*)(id,SEL,SEL,id))objc_msgSend)((id)self,S("performSelectorInBackground:withObject:"),S("runJob:"),NS(code));
}

- (void)fixAllTap:(id)b{
  id alert=((id(*)(id,SEL,id,id,NSInteger))objc_msgSend)(C("UIAlertController"),
    S("alertControllerWithTitle:message:preferredStyle:"),
    NS("Fix Everything?"),NS("Repairs TrollTools damage: backup leftovers, clear icon cache, fix permissions, restore gestalt backup, refresh TrollStore/Dopamine/Sileo, uicache -a, respring. Home layout may reset. Not a reboot."),(NSInteger)1);
  id cancel=((id(*)(id,SEL,id,NSInteger,id))objc_msgSend)(C("UIAlertAction"),
    S("actionWithTitle:style:handler:"),NS("Cancel"),(NSInteger)1,nil);
  void (^handler)(id)=^(id a){ setStatus(NS("Fix Everything running...")); [self startJob:"f"]; };
  id go=((id(*)(id,SEL,id,NSInteger,void*))objc_msgSend)(C("UIAlertAction"),
    S("actionWithTitle:style:handler:"),NS("Fix Everything"),(NSInteger)0,(void*)handler);
  ((void(*)(id,SEL,id))objc_msgSend)(alert,S("addAction:"),cancel);
  ((void(*)(id,SEL,id))objc_msgSend)(alert,S("addAction:"),go);
  ((void(*)(id,SEL,id,BOOL,id))objc_msgSend)(_vc,S("presentViewController:animated:completion:"),alert,YES,nil);
}
- (void)uicacheTap:(id)b{ setStatus(NS("Running uicache -a...")); [self startJob:"u"]; }
- (void)trollTap:(id)b{ setStatus(NS("Refreshing TrollStore...")); [self startJob:"t"]; }
- (void)openURL:(const char*)u{
  id url=((id(*)(id,SEL,id))objc_msgSend)(C("NSURL"),S("URLWithString:"),NS(u));
  id app=M(C("UIApplication"),"sharedApplication");
  ((void(*)(id,SEL,id,id,id))objc_msgSend)(app,S("openURL:options:completionHandler:"),url,
    M(C("NSDictionary"),"dictionary"),nil);
}
- (void)openTrollTap:(id)b{ logLine(NS("Opening TrollStore (apple-magnifier://)...")); [self openURL:"apple-magnifier://"]; }
- (void)sileoTap:(id)b{ logLine(NS("Opening Sileo...")); [self openURL:"sileo://"]; }
- (void)respringTap:(id)b{
  id alert=((id(*)(id,SEL,id,id,NSInteger))objc_msgSend)(C("UIAlertController"),
    S("alertControllerWithTitle:message:preferredStyle:"),
    NS("Respring?"),NS("Restart SpringBoard (Home Screen). Not a reboot, jailbreak stays."),(NSInteger)1);
  id cancel=((id(*)(id,SEL,id,NSInteger,id))objc_msgSend)(C("UIAlertAction"),
    S("actionWithTitle:style:handler:"),NS("Cancel"),(NSInteger)1,nil);
  // handler block: use target-action style via UIAlertAction with block copy
  void (^handler)(id)=^(id a){ [self startJob:"r"]; };
  id go=((id(*)(id,SEL,id,NSInteger,void*))objc_msgSend)(C("UIAlertAction"),
    S("actionWithTitle:style:handler:"),NS("Respring"),(NSInteger)0,(void*)handler);
  ((void(*)(id,SEL,id))objc_msgSend)(alert,S("addAction:"),cancel);
  ((void(*)(id,SEL,id))objc_msgSend)(alert,S("addAction:"),go);
  ((void(*)(id,SEL,id,BOOL,id))objc_msgSend)(_vc,S("presentViewController:animated:completion:"),alert,YES,nil);
}
- (id)button:(CGRect)f title:(const char*)t color:(id)col sel:(const char*)sel{
  id b=((id(*)(id,SEL,NSInteger))objc_msgSend)(C("UIButton"),S("buttonWithType:"),(NSInteger)0);
  ((void(*)(id,SEL,CGRect))objc_msgSend)(b,S("setFrame:"),f);
  ((void(*)(id,SEL,id,NSUInteger))objc_msgSend)(b,S("setTitle:forState:"),NS(t),(NSUInteger)0);
  ((void(*)(id,SEL,id,NSUInteger))objc_msgSend)(b,S("setTitleColor:forState:"),COLOR(1,1,1,1),(NSUInteger)0);
  SET(b,"setBackgroundColor:",col); ROUND(b,16);
  SET(M(b,"titleLabel"),"setFont:",FONT(19,YES));
  ((void(*)(id,SEL,id,SEL,NSUInteger))objc_msgSend)(b,S("addTarget:action:forControlEvents:"),(id)self,S(sel),(NSUInteger)64);
  ADD(_root,b); return b;
}
- (BOOL)application:(id)app didFinishLaunchingWithOptions:(id)opts{
  CGRect b=((CGRect(*)(id,SEL))objc_msgSend)(M(C("UIScreen"),"mainScreen"),S("bounds"));
  CGFloat W=b.size.width,H=b.size.height;
  _win=KEEP(NEW("UIWindow",b));
  _vc=KEEP(M(M(C("UIViewController"),"alloc"),"init"));
  _root=KEEP(M(_vc,"view"));
  ((void(*)(id,SEL,CGRect))objc_msgSend)(_root,S("setFrame:"),b);
  SET(_root,"setBackgroundColor:",SYSCOL("systemGroupedBackgroundColor"));
  SET(_win,"setRootViewController:",_vc);
  ((void(*)(id,SEL))objc_msgSend)(_win,S("makeKeyAndVisible"));

  id title=NEW("UILabel",R(20,54,W-40,40));
  SET(title,"setText:",NS("ZIconFix")); SET(title,"setFont:",FONT(34,YES));
  SET(title,"setTextColor:",SYSCOL("labelColor")); ADD(_root,title);
  id sub=NEW("UILabel",R(20,96,W-40,44));
  SET(sub,"setText:",NS("Icon cache rescue by taym / ZTR. Tap FIX EVERYTHING, wait, phone resprings."));
  SET(sub,"setFont:",FONT(15,NO)); SET(sub,"setTextColor:",SYSCOL("secondaryLabelColor"));
  SETI(sub,"setNumberOfLines:",2); ADD(_root,sub);
  _status=KEEP(NEW("UILabel",R(20,142,W-40,24)));
  SET(_status,"setText:",NS("Ready.")); SET(_status,"setFont:",FONT(15,YES));
  SET(_status,"setTextColor:",COLOR(0.1,0.65,0.3,1)); ADD(_root,_status);

  CGFloat y=176, bh=50, gap=10;
  [self button:R(20,y,W-40,62) title:"FIX EVERYTHING" color:COLOR(0.85,0.15,0.2,1) sel:"fixAllTap:"]; y+=62+gap;
  [self button:R(20,y,W-40,bh) title:"1  Run uicache -a" color:COLOR(0.1,0.65,0.3,1) sel:"uicacheTap:"]; y+=bh+gap;
  [self button:R(20,y,W-40,bh) title:"2  Refresh TrollStore" color:COLOR(0.1,0.45,0.95,1) sel:"trollTap:"]; y+=bh+gap;
  [self button:R(20,y,W-40,bh) title:"3  Respring" color:COLOR(0.95,0.55,0.1,1) sel:"respringTap:"]; y+=bh+gap;
  CGFloat half=(W-52)/2;
  [self button:R(20,y,half,bh) title:"Open TrollStore" color:COLOR(0.35,0.35,0.4,1) sel:"openTrollTap:"];
  [self button:R(32+half,y,half,bh) title:"Open Sileo" color:COLOR(0.35,0.35,0.4,1) sel:"sileoTap:"]; y+=bh+gap;

  _log=KEEP(NEW("UITextView",R(20,y,W-40,H-y-30)));
  SET(_log,"setBackgroundColor:",SYSCOL("secondarySystemGroupedBackgroundColor"));
  SET(_log,"setTextColor:",SYSCOL("labelColor")); SET(_log,"setFont:",FONT(13,NO));
  SETB(_log,"setEditable:",NO); ROUND(_log,12); ADD(_root,_log);
  char line[256];
  snprintf(line,sizeof(line),"ZIconFix 1.0.0 ready. uid=%d",getuid()); logLine(NS(line));
  const char*paths[]={"/var/jb/usr/bin/uicache","/usr/bin/uicache"};
  const char*uic=firstExisting(paths,2);
  logLine(uic?NS("uicache found. Tap 1, wait, tap 2, tap 3 Respring.")
             :NS("uicache NOT found: Sileo search uicache, install, reopen ZIconFix."));
  return YES;
}
@end
int main(int argc,char*argv[]){ return UIApplicationMain(argc,argv,nil,NS("ZIconFixDelegate")); }
