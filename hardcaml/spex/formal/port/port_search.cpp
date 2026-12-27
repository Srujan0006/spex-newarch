// Exhaustive search over all states of the location store's one port (ENGINE.md: One-cycle byte writes, Data table rules 20 to 25, F1.10).
// Order each clock: a context's record read, lane 0, lane 1, the table's write, the table's read, the host.
// Every choice of the specs, lanes, host and starts is followed. `rec 3` is version 3's 4-read load: it must give version 3's published numbers.
//   port_search rec=3|4 n=contexts lanes=0|1|2 b=0|2 gap=16 table=0|1 dl= ds= dst= chain=N starts=0|1 host_starts=0|1
// stores=0: the spec has no store, so none can wait from the run before.
// drop=1: the overflow record's second read is not made in a cycle in which an edge leaves (V6 rule 5; E1x). drop=0: it is always made, and then
// chain: how often in a row an overflow location may be left in its first EVAL cycle for another overflow location (it then reads in every
// cycle); -1 = without limit.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <string>
#include <map>
#include <cstdint>
using namespace std;
static int REC=4,N=1,LANES=0,B=0,GAP=16,TABLE=0,DL=7,DS=8,DST=8,CHAIN=0,STARTS=1,CAP=200,DROP=1,STORES=1,HS=0;
enum {F0,F1,F2n,F2o,E1n,E1o,E2,IDLE,F3v,F4v,E1x,NP};            // F3v, F4v: version 3's 4th read and entry cycle
static inline bool reads(int p){return REC==3?(p==F0||p==F1||p==F2o||p==F3v):(p==F0||p==F1||p==F2o||p==E1o);}
static inline bool eval(int p){return p==E1n||p==E1o||p==E1x||p==E2;}
struct Ctx{int p,ch,st;};
struct Lane{int pend,c,e;};
struct S{Ctx x[2];int turn;Lane l[2];int tw,tr,r;};
static uint64_t dC,dL,dR,TOT; static int CH,RM;
static uint64_t enc(const S&s){uint64_t k=0;for(int i=0;i<N;i++)k=k*dC+((s.x[i].p*CH+s.x[i].ch)*2+s.x[i].st);if(N==2)k=k*2+s.turn;
  for(int i=0;i<LANES;i++)k=k*dL+((s.l[i].c*2+s.l[i].pend)*2+s.l[i].e);if(TABLE)k=k*dR+((s.r*2+s.tw)*2+s.tr);return k;}
static S dec(uint64_t k){S s;memset(&s,0,sizeof s);s.x[1].p=IDLE;if(TABLE){int t=k%dR;k/=dR;s.tr=t&1;s.tw=(t>>1)&1;s.r=t>>2;}
  for(int i=LANES-1;i>=0;i--){int t=k%dL;k/=dL;s.l[i].e=t&1;s.l[i].pend=(t>>1)&1;s.l[i].c=t>>2;}if(N==2){s.turn=k&1;k>>=1;}
  for(int i=N-1;i>=0;i--){int t=k%dC;k/=dC;s.x[i].st=t&1;t>>=1;s.x[i].ch=t%CH;s.x[i].p=t/CH;}return s;}
static int granted(const S&s){if(reads(s.x[s.turn].p))return -1;if(LANES>0&&s.l[0].pend)return 0;if(LANES>1&&s.l[1].pend)return 1;if(TABLE&&s.tw)return 2;if(TABLE&&s.tr)return 3;return 4;}
static bool OPS=true;                                         // further table operations allowed
template<class F> static void succ(const S&s,int allow_start,F f){
  int g=granted(s);S o=s;o.turn=N==2?1-s.turn:0;int me=s.turn;const Ctx c=s.x[me];
  if(g==2)o.tw=0; if(g==3)o.tr=0;
  bool owner=TABLE&&me==0; if(owner&&o.r>0)o.r--;
  // the turn's context
  struct Mv{Ctx x;int op;};Mv mv[24];int m=0;auto add=[&](int p,int ch,int st,int op){mv[m++]={{p,ch,st},op};};
  auto nxt=[&](int op){                                        // after an EVAL cycle: stay, or leave
    if(c.p==E1x){add(F0,0,c.st,op);return;}
    add(E2,0,c.st,op);if(c.p==E1o&&DROP)return;
    if(c.p==E1o){if(CHAIN<0)add(F0,0,c.st,op);else if(c.ch<CHAIN)add(F0,c.ch+1,c.st,op);else add(F0,CHAIN+1,c.st,op);}
    else add(F0,0,c.st,op);};
  switch(c.p){
    case F0:add(F1,c.ch,c.st,0);break;
    case F1:if(REC==4&&DROP){add(F2o,0,c.st,0);add(F2n,0,c.st,0);}else if(REC==3)add(F2o,c.ch,c.st,0);else{if(CHAIN<0||c.ch<=CHAIN)add(F2o,c.ch,c.st,0);add(F2n,0,c.st,0);}break;
    case F2n:add(E1n,0,c.st,0);break;
    case F2o:add(REC==3?F3v:E1o,c.ch,c.st,0);if(REC==4&&DROP)add(E1x,0,c.st,0);break;
    case F3v:add(F4v,0,c.st,0);break;
    case F4v:add(E1n,0,c.st,0);break;
    case E1n:case E1o:case E1x:case E2:nxt(0);if(owner&&OPS&&s.r==0){nxt(1);if(STORES)nxt(2);}break;
    case IDLE:add(IDLE,0,c.st,0);break;}
  if(c.p!=IDLE)add(IDLE,0,c.st,0);
  if((allow_start==1||(allow_start==2&&me==1))&&c.st)add(F0,0,c.st-1,3);
  Lane ln[2][3];int ln_n[2]={1,1};ln[0][0]=o.l[0];ln[1][0]=o.l[1];
  for(int i=0;i<LANES;i++){Lane q=s.l[i];q.pend=q.pend&&g!=i;if(q.c>0)q.c--;ln_n[i]=0;ln[i][ln_n[i]++]=q;
    if(!q.pend&&q.c==0)ln[i][ln_n[i]++]={1,GAP,B>0};
    if(!q.pend&&q.e&&q.c<=GAP-B&&q.c>0)ln[i][ln_n[i]++]={1,GAP,0};}
  for(int j=0;j<m;j++){S t=o;t.x[me]=mv[j].x;
    if(mv[j].op==1){t.tr=1;t.r=DL-1;}else if(mv[j].op==2){t.tw=1;t.tr=1;t.r=DS-1;}else if(mv[j].op==3&&owner){t.tr=1;t.r=DST-1;}
    for(int a=0;a<ln_n[0];a++)for(int b=0;b<ln_n[1];b++){t.l[0]=ln[0][a];t.l[1]=ln[1][b];f(t);}}}
typedef vector<uint64_t> Bits;
static inline bool get(const Bits&b,uint64_t k){return b[k>>6]>>(k&63)&1;}
static inline void put(Bits&b,uint64_t k){b[k>>6]|=1ull<<(k&63);}
template<class F> static void each(const Bits&b,F f){for(size_t i=0;i<b.size();i++){uint64_t w=b[i];while(w){int j=__builtin_ctzll(w);w&=w-1;f((uint64_t)i*64+j);}}}
static uint64_t count(const Bits&b){uint64_t n=0;for(auto w:b)n+=__builtin_popcountll(w);return n;}
static Bits reach(int starts,int allow){Bits seen(TOT/64+1);vector<uint64_t> todo;S s;memset(&s,0,sizeof s);s.x[1].p=IDLE;
  // from Idle contexts and quiet lanes of every phase, a start in any clock; the table's first read comes with that start
  for(int t=0;t<N;t++)for(int c=0;c<(LANES>0?GAP:1);c++)for(int d=0;d<(LANES>1?GAP:1);d++)for(int p=0;p<2;p++)for(int q=0;q<(N==2?2:1);q++){
    s.turn=t;s.l[0]={0,c,0};s.l[1]={0,d,0};s.x[0]={p?E2:IDLE,0,starts};s.x[1]={q?E2:IDLE,0,N==2?starts:0};uint64_t k=enc(s);if(!get(seen,k)){put(seen,k);todo.push_back(k);}}
  while(!todo.empty()){uint64_t k=todo.back();todo.pop_back();succ(dec(k),allow,[&](const S&t){uint64_t q=enc(t);if(!get(seen,q)){put(seen,q);todo.push_back(q);}});}
  return seen;}
// longest wait of a request that is up in every state of `front`; done(s): it is granted in this clock
template<class D> static int wait_(Bits front,int allow,D done){int k=0;uint64_t last=0;while(true){uint64_t n=count(front);if(!n)return k;k++;if(k>CAP||(n==last&&k>120))return -1;last=n;
  Bits nx(front.size());each(front,[&](uint64_t q){S s=dec(q);if(done(s))return;succ(s,allow,[&](const S&t){put(nx,enc(t));});});front.swap(nx);}}
int main(int argc,char**argv){map<string,int*>o={{"rec",&REC},{"n",&N},{"lanes",&LANES},{"b",&B},{"gap",&GAP},{"table",&TABLE},{"dl",&DL},{"ds",&DS},{"dst",&DST},{"chain",&CHAIN},{"starts",&STARTS},{"cap",&CAP},{"drop",&DROP},{"stores",&STORES},{"host_starts",&HS}};
  string what;for(int i=1;i<argc;i++){string a=argv[i];size_t e=a.find('=');if(e==string::npos||!o.count(a.substr(0,e))){fprintf(stderr,"unknown %s\n",argv[i]);return 2;}*o[a.substr(0,e)]=atoi(argv[i]+e+1);}
  CH=(CHAIN<0||DROP||REC==3)?1:CHAIN+2;dC=(uint64_t)NP*CH*2;dL=(GAP+1)*4;RM=max(DL,max(DS,DST));dR=RM*4;
  TOT=1;for(int i=0;i<N;i++)TOT*=dC;if(N==2)TOT*=2;for(int i=0;i<LANES;i++)TOT*=dL;if(TABLE)TOT*=dR;
  printf("record %d, contexts %d, lanes %d (gap %d, again after %d)",REC,N,LANES,GAP,B);if(TABLE)printf(", table %d/%d/%d",DL,DS,DST);if(!STORES)printf(", no store in the spec");if(!DROP)printf(", last read always made");printf(":");
  {Bits r=reach(STARTS,STARTS);printf(" states %llu",(unsigned long long)count(r));
   // lanes: a pending request
   for(int l=0;l<LANES;l++){Bits f(r.size());each(r,[&](uint64_t k){S s=dec(k);if(s.l[l].pend&&s.l[l].c==GAP)put(f,k);});
     printf(" | lane%d %d",l,wait_(f,STARTS,[l](const S&s){return granted(s)==l;}));}
   if(TABLE){ // an operation in this state, in the owner's EVAL cycle; only the operation itself is new
     auto op=[&](int kind){Bits f(r.size());each(r,[&](uint64_t k){S s=dec(k);if(s.turn!=0||s.r!=0||!eval(s.x[0].p))return;OPS=true;
         succ(s,0,[&](const S&t){if(kind==1?(t.r==DL-1&&t.tr&&!(t.tw&&!s.tw)&&(DL!=DS||!t.tw)):(t.r==DS-1&&t.tw&&t.tr))put(f,enc(t));});});return f;};
     OPS=true;Bits a=op(1),c=op(2);OPS=false;
     // a start of the owner itself begins a new request, so it is not followed; the other context's is
     auto w=[&](Bits f,int which){return wait_(f,STARTS?2:0,[which](const S&s){return which==2?granted(s)==2:granted(s)==3;});};
     printf(" | read %d write %d read-after-store %d",w(a,3),w(c,2),w(c,3));
     if(STARTS){Bits f(r.size());each(r,[&](uint64_t k){S s=dec(k);if(s.turn!=0||!s.x[0].st)return;succ(s,1,[&](const S&t){if(t.x[0].st<s.x[0].st&&t.x[0].p==F0)put(f,enc(t));});});
       printf(" after-start %d",wait_(f,2,[](const S&s){return granted(s)==3;}));}
     OPS=true;}
  }
  // the host: its request never meets a start (S6), nor the loads a start began. host_starts=1: it may (the proofs' stronger case)
  {Bits r=reach(HS,HS);printf(" | host%s %d",HS?" with starts":"",wait_(r,HS,[](const S&s){return granted(s)==4;}));}
  printf("\n");}
