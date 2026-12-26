// ZIconFix 1.2.0 DEEP FIX by taym / ZTR — icon cache rescue app (jailbreak deb).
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

static id _win,_vc,_root,_content,_log,_status;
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


@interface NSObject (ZIconFixLog) - (void)bgLog:(const char*)s; @end
static id FM(void){ return M(C("NSFileManager"),"defaultManager"); }
static id dirList(const char*path){
  return ((id(*)(id,SEL,id,id*))objc_msgSend)(FM(),S("contentsOfDirectoryAtPath:error:"),NS(path),NULL);
}
static NSInteger countOf(id a){ return a?((NSInteger(*)(id,SEL))objc_msgSend)(a,S("count")):0; }
static id itemAt(id a,NSInteger i){ return ((id(*)(id,SEL,NSUInteger))objc_msgSend)(a,S("objectAtIndex:"),(NSUInteger)i); }
static BOOL containsCI(id str,const char*key){
  if(!str)return NO; id low=M(str,"lowercaseString");
  typedef struct{NSUInteger loc,len;} NSR;
  NSR r=((NSR(*)(id,SEL,id))objc_msgSend)(low,S("rangeOfString:"),NS(key));
  return r.loc!=(NSUInteger)-1;
}
// Exact bundle-id matching: scan containers, read Info.plist CFBundleIdentifier,
// compare EQUALITY (case-insensitive). No substring name matching (Stocks bug).
static BOOL eqCI(id a,const char*b){
  if(!a)return NO;
  NSInteger r=((NSInteger(*)(id,SEL,id))objc_msgSend)(a,S("caseInsensitiveCompare:"),NS(b));
  return r==0;
}
static id bundleIdOf(const char*appPath){
  char plist[700]; snprintf(plist,sizeof(plist),"%s/Info.plist",appPath);
  id info=((id(*)(id,SEL,id))objc_msgSend)(C("NSDictionary"),S("dictionaryWithContentsOfFile:"),NS(plist));
  return info?M1(info,"objectForKey:",NS("CFBundleIdentifier")):nil;
}
// wanted bundle ids per label
static const char* wantedId(const char*label){
  if(!strstr(label,"x")){}
  // label is key
  struct {const char*k,*v;} map[]={
    {"trollstore","com.opa334.trollstore"},
    {"trollstorelite","com.opa334.trollstorelite"},
    {"dopamine","com.opa334.Dopamine"},
    {"trolltools","net.sourceloc.TrollTools"},
    {"persistence","com.apple.stocks"},
    {"sileo","org.coolstar.SileoStore"},
  };
  for(int i=0;i<6;i++){ // exact key equality via strcmp emulation
    const char*a=label,*b=map[i].k; int eq=1;
    while(*a&&*b){ if(*a!=*b){eq=0;break;} a++;b++; }
    if(eq&&*a==*b)return map[i].v;
  }
  return label;
}
static int findContainerApps(const char*key,char out[][512],int maxOut){
  const char*want=wantedId(key);
  int found=0; id dirs=dirList("/var/containers/Bundle/Application");
  for(NSInteger i=0;i<countOf(dirs)&&found<maxOut;i++){
    char base[512]; snprintf(base,sizeof(base),"/var/containers/Bundle/Application/%s",UTF(itemAt(dirs,i)));
    id subs=dirList(base);
    for(NSInteger j=0;j<countOf(subs)&&found<maxOut;j++){
      id nm=itemAt(subs,j);
      if(!containsCI(nm,".app"))continue;
      char full[512]; snprintf(full,sizeof(full),"%s/%s",base,UTF(nm));
      id bid=bundleIdOf(full);
      if(eqCI(bid,want)){ snprintf(out[found],512,"%s",full); found++; }
    }
  }
  return found;
}
// system apps exact too
static int findSystemApps(const char*key,char out[][512],int maxOut){
  const char*want=wantedId(key); int found=0;
  const char*roots[]={"/Applications","/var/jb/Applications"};
  for(int r=0;r<2;r++){ id subs=dirList(roots[r]);
    for(NSInteger j=0;j<countOf(subs)&&found<maxOut;j++){
      id nm=itemAt(subs,j); if(!containsCI(nm,".app"))continue;
      char full[512]; snprintf(full,sizeof(full),"%s/%s",roots[r],UTF(nm));
      if(eqCI(bundleIdOf(full),want)){ snprintf(out[found],512,"%s",full); found++; }
    }
  }
  return found;
}
static void describeApp(id self,const char*label,const char*path){
  char line[1024];
  if(!existsP(path)){ snprintf(line,sizeof(line),"%s: NOT FOUND %s",label,path); [self bgLog:line]; return; }
  char plist[600]; snprintf(plist,sizeof(plist),"%s/Info.plist",path);
  id info=((id(*)(id,SEL,id))objc_msgSend)(C("NSDictionary"),S("dictionaryWithContentsOfFile:"),NS(plist));
  id bid=info?M1(info,"objectForKey:",NS("CFBundleIdentifier")):nil;
  id exe=info?M1(info,"objectForKey:",NS("CFBundleExecutable")):nil;
  char exePath[700]; snprintf(exePath,sizeof(exePath),"%s/%s",path,exe?UTF(exe):"?");
  int xok=access(exePath,1); // X_OK
  snprintf(line,sizeof(line),"%s: %s id=%s exec=%s executable=%s",label,path,bid?UTF(bid):"?",exe?UTF(exe):"?",xok==0?"YES":"NO");
  [self bgLog:line];
  // document types (share sheet IPA handling)
  id docs=info?M1(info,"objectForKey:",NS("CFBundleDocumentTypes")):nil;
  snprintf(line,sizeof(line),"  documentTypes=%ld (share-sheet IPA route)",(long)countOf(docs)); [self bgLog:line];
  char plugins[600]; snprintf(plugins,sizeof(plugins),"%s/PlugIns",path);
  id plugs=dirList(plugins);
  snprintf(line,sizeof(line),"  PlugIns/appex count=%ld",(long)countOf(plugs)); [self bgLog:line];
  for(NSInteger i=0;i<countOf(plugs);i++){ snprintf(line,sizeof(line),"    appex: %s",UTF(itemAt(plugs,i))); [self bgLog:line]; }
}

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
  } else if(code[0]=='d'){ // DIAGNOSE deep
    [self bgLog:"=== DIAGNOSE 1.2 ==="];
    snprintf(line,sizeof(line),"uid=%d (0=root, 501=mobile)",getuid()); [self bgLog:line];
    const char*tools[]={"uicache","trollstorehelper","lsregister","sbreload","killall","ldid","dpkg"};
    for(int i=0;i<7;i++){ const char*t=findTool(tools[i]);
      snprintf(line,sizeof(line),"tool %s: %s",tools[i],t?t:"MISSING"); [self bgLog:line]; }
    const char*keys[]={"trollstore","trollstorelite","dopamine","trolltools","persistence","sileo"};
    for(int k=0;k<6;k++){
      char sf[4][512]; int sn=findSystemApps(keys[k],sf,4);
      char found[6][512]; int n=findContainerApps(keys[k],found,6);
      snprintf(line,sizeof(line),"%s (%s): system=%d container=%d",keys[k],wantedId(keys[k]),sn,n); [self bgLog:line];
      for(int i=0;i<sn;i++) describeApp(self,keys[k],sf[i]);
      for(int i=0;i<n;i++) describeApp(self,keys[k],found[i]);
      if(keys[k][0]=='p'&&n+sn>0)[self bgLog:"  persistence host = Stocks.app com.apple.stocks (normal TrollStore helper host, NOT TrollStore itself)"];
    }
    if(!findTool("trollstorehelper"))[self bgLog:"trollstorehelper MISSING -> real route: TrollStore Lite (Havoc) button > install in Sileo > Settings > Transfer TrollStore Apps + Refresh App Registrations. Helper binary not bundled (opa334 TrollStore code, install official)."];
    id prefs=dirList("/var/mobile/Library/Preferences"); int hits=0;
    for(NSInteger i=0;i<countOf(prefs);i++){ id nm=itemAt(prefs,i);
      if(containsCI(nm,"trolltools")||containsCI(nm,"sourceloc")||containsCI(nm,".opa.")||containsCI(nm,"opa334")){ hits++; if(hits>10)continue;
        snprintf(line,sizeof(line),"leftover pref: %s",UTF(nm)); [self bgLog:line]; } }
    snprintf(line,sizeof(line),"TrollTools/opa prefs (only exact names, max 10 shown): %d",hits); [self bgLog:line];
    [self bgLog:existsP("/var/mobile/Library/ZIconFix-backup/IconState.plist")?
      "Layout backup EXISTS (Restore Layout button can bring icons back).":
      "No layout backup found."];
    [self bgLog:"NOTE: icon-cache reload demotes TrollStore apps to user signing; they stop opening/share until persistence helper or TrollStore Lite re-registers them."];
    [self bgLog:"=== DIAGNOSE done, tap Share Log ==="];
    [self bgStatus:"Diagnose done. Share Log or DEEP FIX."];
  } else if(code[0]=='l'){ // restore layout backup
    const char*bak="/var/mobile/Library/ZIconFix-backup/IconState.plist";
    if(!existsP(bak)){ [self bgLog:"No IconState backup, cannot restore layout."]; }
    else{
      spawnTool("cp",(char*)bak,(char*)"/var/mobile/Library/SpringBoard/IconState.plist",NULL);
      spawnTool("chown",(char*)"mobile:mobile",(char*)"/var/mobile/Library/SpringBoard/IconState.plist",NULL);
      [self bgLog:"Layout backup restored. Respring to see old icon layout."];
      [self bgStatus:"Layout restored. Respring next."];
    }

  } else if(code[0]=='f'){ // DEEP FIX 1.2 (no uicache -a, no layout wipe)
    [self bgLog:"=== DEEP FIX 1.2 start (no icon relayout) ==="];
    const char*uic=findTool("uicache");
    spawnTool("mkdir",(char*)"-p",(char*)"/var/mobile/Library/ZIconFix-backup",NULL);
    // 1 TrollTools prefs backup-move + opa/carrier restore
    [self bgLog:"[1/7] TrollTools leftovers backup, opa/carrier restore..."];
    id prefs=dirList("/var/mobile/Library/Preferences"); int moved=0;
    for(NSInteger i=0;i<countOf(prefs);i++){ id nm=itemAt(prefs,i);
      if(containsCI(nm,"trolltools")){ char src[512],dst[512];
        snprintf(src,sizeof(src),"/var/mobile/Library/Preferences/%s",UTF(nm));
        snprintf(dst,sizeof(dst),"/var/mobile/Library/ZIconFix-backup/%s",UTF(nm));
        if(spawnTool("mv",src,dst,NULL)==0)moved++; } }
    id baks=dirList("/var/mobile/Library/ZIconFix-backup"); int restored=0;
    for(NSInteger i=0;i<countOf(baks);i++){ id nm=itemAt(baks,i);
      if((containsCI(nm,"opa")||containsCI(nm,"carrier"))&&!existsP(UTF(M1(NS("/var/mobile/Library/Preferences/"),"stringByAppendingString:",nm)))){
        char src[512],dst[512];
        snprintf(src,sizeof(src),"/var/mobile/Library/ZIconFix-backup/%s",UTF(nm));
        snprintf(dst,sizeof(dst),"/var/mobile/Library/Preferences/%s",UTF(nm));
        if(spawnTool("cp",src,dst,NULL)==0)restored++; } }
    snprintf(line,sizeof(line),"  TrollTools prefs moved=%d, opa/carrier restored=%d",moved,restored); [self bgLog:line];
    // 2 fix exec perms on found apps
    [self bgLog:"[2/7] Fixing app exec permissions..."];
    const char*keys[]={"trollstore","trollstorelite","dopamine","trolltools","persistence","sileo"};
    char allApps[24][512]; int na=0;
    for(int k=0;k<6;k++){
      char sf[4][512]; int sn=findSystemApps(keys[k],sf,4);
      for(int i=0;i<sn&&na<24;i++){ snprintf(allApps[na],512,"%s",sf[i]); na++; }
      char found[6][512]; int n=findContainerApps(keys[k],found,6);
      for(int i=0;i<n&&na<24;i++){ snprintf(allApps[na],512,"%s",found[i]); na++; } }
    if(existsP("/var/jb/Applications/ZIconFix.app")&&na<24){ snprintf(allApps[na],512,"/var/jb/Applications/ZIconFix.app"); na++; }
    snprintf(line,sizeof(line),"  apps found to repair: %d",na); [self bgLog:line];
    for(int i=0;i<na;i++){
      char plist[600]; snprintf(plist,sizeof(plist),"%s/Info.plist",allApps[i]);
      id info=((id(*)(id,SEL,id))objc_msgSend)(C("NSDictionary"),S("dictionaryWithContentsOfFile:"),NS(plist));
      id exe=info?M1(info,"objectForKey:",NS("CFBundleExecutable")):nil;
      if(exe){ char ep[700]; snprintf(ep,sizeof(ep),"%s/%s",allApps[i],UTF(exe));
        int rc=spawnTool("chmod",(char*)"755",ep,NULL);
        snprintf(line,sizeof(line),"  chmod755 %s exit %d",ep,rc); [self bgLog:line]; }
      char plugs[600]; snprintf(plugs,sizeof(plugs),"%s/PlugIns",allApps[i]);
      id pl=dirList(plugs);
      for(NSInteger j=0;j<countOf(pl);j++){ char ap[800];
        snprintf(ap,sizeof(ap),"%s/%s",plugs,UTF(itemAt(pl,j)));
        spawnTool("chmod",(char*)"-R",(char*)"755",ap); }
    }
    // 3 trollstorehelper refresh (the real re-register)
    [self bgLog:"[3/7] trollstorehelper refresh (re-register TrollStore apps)..."];
    const char*tsh=findTool("trollstorehelper");
    if(tsh){ char *argv[]={(char*)tsh,(char*)"refresh",NULL}; id out=nil;
      int rc=runCmd(argv,&out);
      snprintf(line,sizeof(line),"  trollstorehelper refresh exit %d",rc); [self bgLog:line];
      if(out&&((NSInteger(*)(id,SEL))objc_msgSend)(out,S("length"))>0)
        ((void(*)(id,SEL,SEL,id,BOOL))objc_msgSend)((id)self,S("performSelectorOnMainThread:withObject:waitUntilDone:"),S("uiLog:"),out,NO);
    } else [self bgLog:"  trollstorehelper MISSING (not bundled, opa334 official code): tap TrollStore Lite (Havoc) button > Sileo install > open Lite > Settings > Transfer TrollStore Apps > Refresh App Registrations > Respring. That is the real re-register."];
    // 4 targeted uicache -p each app (NOT -a)
    [self bgLog:"[4/7] Targeted registration uicache -p (no relayout)..."];
    if(uic){ for(int i=0;i<na;i++){ char *argv[]={(char*)uic,(char*)"-p",allApps[i],NULL}; id out=nil;
        int rc=runCmd(argv,&out);
        snprintf(line,sizeof(line),"  uicache -p %s exit %d",allApps[i],rc); [self bgLog:line]; } }
    else [self bgLog:"  uicache missing, Sileo install uicache."];
    // 5 lsregister if present
    [self bgLog:"[5/7] LaunchServices lsregister..."];
    const char*lsr=findTool("lsregister");
    if(lsr){ for(int i=0;i<na;i++){ char *argv[]={(char*)lsr,(char*)"-f",allApps[i],NULL}; id out=nil;
        int rc=runCmd(argv,&out);
        snprintf(line,sizeof(line),"  lsregister -f %s exit %d",allApps[i],rc); [self bgLog:line]; } }
    else [self bgLog:"  lsregister not present, skipped (uicache path used)."];
    // 6 iconservices cache clear only (backup, no IconState delete)
    [self bgLog:"[6/7] IconServices cache clear (layout kept)..."];
    const char*ic="/var/mobile/Library/Caches/com.apple.iconservices";
    if(existsP(ic)){ spawnTool("cp",(char*)"-r",(char*)ic,(char*)"/var/mobile/Library/ZIconFix-backup/iconservices-deepfix");
      int rc=spawnTool("rm",(char*)"-rf",(char*)ic,NULL);
      snprintf(line,sizeof(line),"  iconservices cleared exit %d, IconState untouched",rc); [self bgLog:line]; }
    else [self bgLog:"  iconservices cache already clean."];
    spawnTool("chown",(char*)"-R",(char*)"mobile:mobile",(char*)"/var/mobile/Library/Caches");
    // 7 respring
    [self bgLog:"[7/7] Respringing..."];
    [self bgStatus:"Deep Fix done. Respringing..."];
    const char*tool=findTool("sbreload");
    if(tool){ char *argv[]={(char*)tool,NULL}; id out=nil; runCmd(argv,&out); }
    else { const char*ka=findTool("killall");
      if(ka){ char *argv[]={(char*)ka,(char*)"-9",(char*)"SpringBoard",NULL}; id out=nil; runCmd(argv,&out); } }
    [self bgLog:"=== DEEP FIX done. If TrollStore still dead: TrollStore Lite (Havoc) button, transfer apps, Refresh App Registrations. ==="];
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
    NS("DEEP FIX?"),NS("Re-registers TrollStore/container apps (trollstorehelper refresh + targeted uicache -p), fixes exec perms, cleans TrollTools leftovers, clears iconservices only. NO icon relayout, NO uicache -a, not a reboot."),(NSInteger)1);
  id cancel=((id(*)(id,SEL,id,NSInteger,id))objc_msgSend)(C("UIAlertAction"),
    S("actionWithTitle:style:handler:"),NS("Cancel"),(NSInteger)1,nil);
  void (^handler)(id)=^(id a){ setStatus(NS("DEEP FIX running...")); [self startJob:"f"]; };
  id go=((id(*)(id,SEL,id,NSInteger,void*))objc_msgSend)(C("UIAlertAction"),
    S("actionWithTitle:style:handler:"),NS("DEEP FIX"),(NSInteger)0,(void*)handler);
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

- (void)diagTap:(id)b{ setStatus(NS("Diagnosing...")); [self startJob:"d"]; }
- (void)layoutTap:(id)b{ setStatus(NS("Restoring layout...")); [self startJob:"l"]; }
- (void)liteTap:(id)b{ logLine(NS("TrollStore Lite steps: 1 Sileo add source https://havoc.app 2 search TrollStore Lite by opa334 install 3 open Lite Settings 4 Transfer TrollStore Apps 5 Refresh App Registrations 6 Respring. Opening Havoc page...")); [self openURL:"https://havoc.app/package/trollstorelite"]; }
- (void)dopaTap:(id)b{ logLine(NS("Dopamine cert cannot be un-revoked. Download Dopamine IPA, install via TrollStore/TrollStore Lite permanent.")); [self openURL:"https://github.com/opa334/Dopamine/releases/download/3.0.13/Dopamine.ipa"]; }
- (void)jbTap:(id)b{ logLine(NS("Opening jailbreaks.app fallback signed Dopamine (cert may die again)...")); [self openURL:"https://jailbreaks.app"]; }
- (void)shareTap:(id)b{
  id txt=M(_log,"text"); if(!txt)txt=NS("ZIconFix log empty");
  id items=((id(*)(id,SEL,id))objc_msgSend)(C("NSArray"),S("arrayWithObject:"),txt);
  id av=M(C("UIActivityViewController"),"alloc");
  av=((id(*)(id,SEL,id,id))objc_msgSend)(av,S("initWithActivityItems:applicationActivities:"),items,nil);
  ((void(*)(id,SEL,id,BOOL,id))objc_msgSend)(_vc,S("presentViewController:animated:completion:"),av,YES,nil);
}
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
  ADD(_content,b); return b;
}
- (BOOL)application:(id)app didFinishLaunchingWithOptions:(id)opts{
  CGRect b=((CGRect(*)(id,SEL))objc_msgSend)(M(C("UIScreen"),"mainScreen"),S("bounds"));
  CGFloat W=b.size.width;
  _win=KEEP(NEW("UIWindow",b));
  _vc=KEEP(M(M(C("UIViewController"),"alloc"),"init"));
  _root=KEEP(M(_vc,"view"));
  ((void(*)(id,SEL,CGRect))objc_msgSend)(_root,S("setFrame:"),b);
  SET(_root,"setBackgroundColor:",SYSCOL("systemGroupedBackgroundColor"));
  id scroll=KEEP(NEW("UIScrollView",b)); ADD(_root,scroll);
  _content=KEEP(NEW("UIView",R(0,0,W,980)));
  SET(_content,"setBackgroundColor:",SYSCOL("systemGroupedBackgroundColor"));
  ADD(scroll,_content);
  typedef struct{CGFloat w,h;} SZ; SZ cs={W,980};
  ((void(*)(id,SEL,SZ))objc_msgSend)(scroll,S("setContentSize:"),cs);
  SET(_win,"setRootViewController:",_vc);
  ((void(*)(id,SEL))objc_msgSend)(_win,S("makeKeyAndVisible"));

  id title=NEW("UILabel",R(20,54,W-40,40));
  SET(title,"setText:",NS("ZIconFix")); SET(title,"setFont:",FONT(34,YES));
  SET(title,"setTextColor:",SYSCOL("labelColor")); ADD(_content,title);
  id sub=NEW("UILabel",R(20,96,W-40,44));
  SET(sub,"setText:",NS("DEEP FIX 1.2 by taym / ZTR. Diagnose first, DEEP FIX re-registers TrollStore apps, no relayout."));
  SET(sub,"setFont:",FONT(15,NO)); SET(sub,"setTextColor:",SYSCOL("secondaryLabelColor"));
  SETI(sub,"setNumberOfLines:",2); ADD(_content,sub);
  _status=KEEP(NEW("UILabel",R(20,142,W-40,24)));
  SET(_status,"setText:",NS("Ready.")); SET(_status,"setFont:",FONT(15,YES));
  SET(_status,"setTextColor:",COLOR(0.1,0.65,0.3,1)); ADD(_content,_status);

  CGFloat y=176, bh=46, gap=9;
  [self button:R(20,y,W-40,60) title:"DEEP FIX" color:COLOR(0.85,0.15,0.2,1) sel:"fixAllTap:"]; y+=60+gap;
  [self button:R(20,y,W-40,bh) title:"Diagnose (send log)" color:COLOR(0.1,0.45,0.95,1) sel:"diagTap:"]; y+=bh+gap;
  CGFloat half=(W-52)/2;
  [self button:R(20,y,half,bh) title:"Share Log" color:COLOR(0.35,0.35,0.4,1) sel:"shareTap:"];
  [self button:R(32+half,y,half,bh) title:"Restore Layout" color:COLOR(0.35,0.35,0.4,1) sel:"layoutTap:"]; y+=bh+gap;
  [self button:R(20,y,W-40,bh) title:"TrollStore Lite (Havoc)" color:COLOR(0.55,0.2,0.85,1) sel:"liteTap:"]; y+=bh+gap;
  [self button:R(20,y,half,bh) title:"Dopamine IPA" color:COLOR(0.1,0.65,0.3,1) sel:"dopaTap:"];
  [self button:R(32+half,y,half,bh) title:"jailbreaks.app" color:COLOR(0.35,0.35,0.4,1) sel:"jbTap:"]; y+=bh+gap;
  [self button:R(20,y,W-40,bh) title:"Refresh TrollStore" color:COLOR(0.1,0.45,0.95,1) sel:"trollTap:"]; y+=bh+gap;
  [self button:R(20,y,W-40,bh) title:"uicache -a (relayout warn)" color:COLOR(0.6,0.4,0.1,1) sel:"uicacheTap:"]; y+=bh+gap;
  [self button:R(20,y,W-40,bh) title:"Respring" color:COLOR(0.95,0.55,0.1,1) sel:"respringTap:"]; y+=bh+gap;
  [self button:R(20,y,half,bh) title:"Open TrollStore" color:COLOR(0.35,0.35,0.4,1) sel:"openTrollTap:"];
  [self button:R(32+half,y,half,bh) title:"Open Sileo" color:COLOR(0.35,0.35,0.4,1) sel:"sileoTap:"]; y+=bh+gap;

  _log=KEEP(NEW("UITextView",R(20,y,W-40,240)));
  SET(_log,"setBackgroundColor:",SYSCOL("secondarySystemGroupedBackgroundColor"));
  SET(_log,"setTextColor:",SYSCOL("labelColor")); SET(_log,"setFont:",FONT(13,NO));
  SETB(_log,"setEditable:",NO); ROUND(_log,12); ADD(_content,_log);
  char line[256];
  snprintf(line,sizeof(line),"ZIconFix 1.2.0 DEEP FIX ready. uid=%d. Diagnose first bro.",getuid()); logLine(NS(line));
  const char*paths[]={"/var/jb/usr/bin/uicache","/usr/bin/uicache"};
  const char*uic=firstExisting(paths,2);
  logLine(uic?NS("uicache found. Diagnose, then DEEP FIX. Do NOT reboot.")
             :NS("uicache NOT found: Sileo search uicache, install, reopen ZIconFix."));
  return YES;
}
@end
int main(int argc,char*argv[]){ return UIApplicationMain(argc,argv,nil,NS("ZIconFixDelegate")); }
