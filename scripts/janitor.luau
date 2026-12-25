local a local b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u={function()a(1)return(
function(...)local b,c=
[[https://raw.githubusercontent.com/Adi0nt/Utilities-Plus/refs/heads/main/scripts/promise.luau]]
local function d()if c then return c end local e=(game).HttpGetAsync or(game).
HttpGet if type(e)~='function'then return nil end local f,g=pcall(e,game,b)if
not f or type(g)~='string'then return nil end local h=loadstring(g,
'promise.luau')if type(h)~='function'then return nil end local i,j=pcall(h)if i
and type(j)=='table'then c=j return c end return nil end local e,f,g,h=
setmetatable({},{__tostring=function()return'LinkToInstanceIndex'end}),
[[Object is a %* and as such expected `true?` for the method name and instead got %*. Traceback: %*]]
,
[[Object %* doesn't have method %*, are you sure you want to add it? Traceback: %*]]
,
[[Invalid argument #1 to 'Janitor:AddPromise' (Promise expected, got %* (%*)) Traceback: %*]]
local i={}local j=i i.ClassName='Janitor'i.CurrentlyCleaning=true i.
SuppressInstanceReDestroy=false(i).__index=i local k,l=setmetatable({},{__mode=
'k'}),{['function']=true,thread=true,RBXScriptConnection='Disconnect'}function i
.new()return(setmetatable({CurrentlyCleaning=false},i))end function i.Is(m)
return type(m)=='table'and getmetatable(m)==i end i.instanceof=i.Is
local function m(n,o)local p=k[n]if p then local q=p[o]if not q then return n
end local r=n[q]if r then if r==true then if type(q)=='function'then q()else
local s if coroutine.running()~=q then s=pcall(function()task.cancel(q)end)end
if not s then local t=q task.defer(function()task.cancel(t)end)end end else
local s=q[r]if s then if n.SuppressInstanceReDestroy and r=='Destroy'and typeof(
q)=='Instance'then pcall(s,q)else s(q)end end end n[q]=nil end p[o]=nil end
return n end local function n(o,p,q,r)if r then m(o,r)local s=k[o]if not s then
s={}k[o]=s end s[r]=p end local s=typeof(p)local t=q or l[s]or'Destroy'if s==
'function'or s=='thread'then if t~=true then warn(string.format(f,s,tostring(t),
debug.traceback(nil,2)))end else if not(p)[t]then warn(string.format(g,tostring(
p),tostring(t),debug.traceback(nil,2)))end end o[p]=t return p end j.Add=n
function i:AddObject(o,p,q,...)return n(self,o.new(...),p,q)end function i:
AddPromise(o)local p=d()if not p then return o end if not p.is(o)then error(
string.format(h,typeof(o),tostring(o),debug.traceback(nil,2)))end if o:
getStatus()==p.Status.Started then local q=newproxy(false)local r=n(self,p.new(
function(r,s,t)if t(function()o:cancel()end)then return end r(o)end),'cancel',q)
r:finally(function()m(self,q)end)return r end return o end j.Remove=m function j
:RemoveNoClean(o)local p=k[self]if p then local q=p[o]if q then self[q]=nil p[o]
=nil end end return self end function i:RemoveList(...)local o=k[self]if o then
local p=select('#',...)if p==1 then return m(self,...)end if p==2 then local q,r
=...m(self,q)m(self,r)return self end if p==3 then local q,r,s=...m(self,q)m(
self,r)m(self,s)return self end for q=1,p do local r=select(q,...)m(self,r)end
end return self end function i:RemoveListNoClean(...)local o=k[self]if o then
local p=select('#',...)if p==1 then local q=...local r=o[q]if r then self[r]=nil
o[q]=nil end return self end if p==2 then local q,r=...local s=o[q]if s then
self[s]=nil o[q]=nil end local t=o[r]if t then self[t]=nil o[r]=nil end return
self end if p==3 then local q,r,s=...local t=o[q]if t then self[t]=nil o[q]=nil
end local u=o[r]if u then self[u]=nil o[r]=nil end local v=o[s]if v then self[v]
=nil o[s]=nil end return self end for q=1,p do local r=select(q,...)local s=o[r]
if s then self[s]=nil o[r]=nil end end end return self end function i:Get(o)
local p=k[self]return(p and{(p[o])}or{nil})[1]end function i:GetAll()local o=k[
self]return(o and{(table.freeze(table.clone(o)))}or{{}})[1]end local function o(
p)return function()for q,r in next,p do if q~='SuppressInstanceReDestroy'then
return q,r end end end end local function p(q)if not q.CurrentlyCleaning then q.
CurrentlyCleaning=nil local r=o(q)local s,t=r()while s and t do if t==true then
if type(s)=='function'then s()elseif type(s)=='thread'then local u if coroutine.
running()~=s then u=pcall(function()task.cancel(s)end)end if not u then local v=
s task.defer(function()task.cancel(v)end)end end else local u=((s)[t])if u then
if q.SuppressInstanceReDestroy and t=='Destroy'and typeof(s)=='Instance'then
pcall(u,s)else u(s)end end end q[s]=nil s,t=r()end local u=k[q]if u then table.
clear(u)k[q]=nil end q.CurrentlyCleaning=false end end j.Cleanup=p function i:
Destroy()p(self)table.clear(self)setmetatable(self,nil)end j.__call=p
local function q(r,s,t)local u=(t and{(newproxy(false))}or{e})[1]return n(r,s.
Destroying:Connect(function()p(r)end),'Disconnect',u)end j.LinkToInstance=q;(i).
LegacyLinkToInstance=q function i:LinkToInstances(...)local r=i.new()for s=1,
select('#',...)do local t=select(s,...)if typeof(t)~='Instance'then continue end
r:Add(q(self,t,true),'Disconnect')end return r end function j:__tostring()return
'Janitor'end return i end)()end},{{1,2,{'Janitor'}}},'0.4.2','Utilities Plus',
string,task,setmetatable,error,next,table,unpack,coroutine,script,type,require,
pcall,tostring,tonumber,_VERSION local v,w,x,y,z,A,B=k.insert,k.remove,k.freeze
or function(v)return v end,m.wrap,f.sub,f.match,f.gmatch if t and z(t,1,4)==
'Lune'then local C,D=q(p,'@lune/task')if C and D then g=D end end local C=g and
g.defer local D,E,F,G,H,I,J,K,L=C or function(D,...)y(D)(...)end,{[1]='Folder',[
2]='ModuleScript',[3]='Script',[4]='LocalScript',[5]='StringValue'},{},{},{},{},
{},{},{}local M,N={GetFullName={{},function(M)local N,O=M.Name,M.Parent while O
do N=O.Name..'.'..N O=O.Parent end return N end},GetChildren={{},function(M)
local N={}for O in j,L[M]do v(N,O)end return N end},GetDescendants={{},function(
M)local N={}for O in j,L[M]do v(N,O)for P,Q in j,O:GetDescendants()do v(N,Q)end
end return N end},FindFirstChild={{'string','boolean?'},function(M,N,O)local P=L
[M]for Q in j,P do if Q.Name==N then return Q end end if O then for Q in j,P do
return Q:FindFirstChild(N,true)end end end},FindFirstAncestor={{'string'},
function(M,N)local O=M.Parent while O do if O.Name==N then return O end O=O.
Parent end end},WaitForChild={{'string','number?'},function(M,N)return M:
FindFirstChild(N)end}},{}for O,P in j,M do local Q,R,S=P[1],P[2],{}for T,U in j,
Q do local V,W=A(U,'^([^%?]+)(%??)')S[T]={V,W}end N[O]=function(T,...)if not L[T
]then i("Expected ':' not '.' calling member function "..O,2)end local U={...}
for V,W in j,S do local X=U[V]local Y,Z,_=o(X),W[1],W[2]if X==nil and not _ then
i('Argument '..X..' missing or nil',3)end if Z~='any'and Y~=Z and not(Y=='nil'
and _)then i('Argument '..V..' expects type "'..Z..'", got "'..Y..'"',2)end end
return R(T,...)end end local function O(P,Q,R)local S,T=(h({},{__mode='k'}))
local function U(V)i(V..' is not a valid (virtual) member of '..P..' "'..Q..'"',
3)end local function V(W)i('Unable to assign (virtual) property '..W..
'. Property is read only',3)end local W,X={},{}X.__metatable=false X.__index=
function(Y,Z)if Z=='ClassName'then return P elseif Z=='Name'then return Q elseif
Z=='Parent'then return R elseif P=='StringValue'and Z=='Value'then return T else
local _=N[Z]if _ then return _ end end for _ in j,S do if _.Name==Z then return
_ end end U(Z)end X.__newindex=function(Y,Z,_)if Z=='ClassName'then V(Z)elseif Z
=='Name'then Q=_ elseif Z=='Parent'then if _==W then return end if R~=nil then L
[R][W]=nil end R=_ if _~=nil then L[_][W]=true end elseif P=='StringValue'and Z
=='Value'then T=_ else U(Z)end end X.__tostring=function()return Q end h(W,X)L[W
]=S if R~=nil then L[R][W]=true end return W end local function P(Q,R)local S,T,
U,V=Q[1],Q[2],Q[3],Q[4]local W=E[T]local X=U and w(U,1)or W local Y=O(W,X,R)F[S]
=Y if U then for Z,_ in j,U do Y[Z]=_ end end if V then for Z,_ in j,V do P(_,Y)
end end return Y end local Q=O('Folder','['..e..']')for R,S in j,c do P(S,Q)end
for R,S in j,b do local T=F[R]G[T]=S H[T]=R local U=T.ClassName if U==
'LocalScript'or U=='Script'then v(J,T)end end local function R(S)local T,U=S.
ClassName,I[S]if U and T=='ModuleScript'then return l(U)end local V=G[S]
local function W(X)X=r(X)local Y,Z,_=S:GetFullName(),A(X,'[^:]+:(%d+): (.+)')if
not Z or not u then return Y..':*: '..(_ or X)end Z=s(Z)local aa=H[S]local ab=u[
aa]local ac=Z-ab+1 if ac<0 then ac='?'end return Y..':'..ac..': '.._ end if T==
'LocalScript'or T=='Script'then local aa,ab=q(V)if not aa then i(W(ab),0)end
else local aa={q(V)}local ab=w(aa,1)if not ab then local ac=w(aa,1)i(W(ac),0)end
I[S]=aa return l(aa)end end function a(aa)local ab=F[aa]local function ac(S,...)
local T={q(S,...)}local U=w(T,1)if not U then i(T[1],3)end return l(T)end local
S=x(h({},{__index=K,__newindex=function(S,T,U)K[T]=U end,__len=function()return#
K end,__iter=function()return j,K end}))local T,U=x{version=d,envname=e,shared=S
,script=n,require=p},ab local function V(W,...)local X,Y,Z=o(W),
'Attempted to call require with a non-ModuleScript',
'Attempted to call require with self'if X=='table'and L[W]then if W.ClassName~=
'ModuleScript'then i(Y,2)elseif W==ab then i(Z,2)end return R(W)elseif X==
'string'and z(W,1,1)~='@'then if#W==0 then i(
'Attempted to call require with empty string',2)end local _=ab if z(W,1,1)=='/'
then _=Q elseif z(W,1,2)=='./'then W=z(W,3)end local ad for ae in B(W,
'([^/]*)/?')do local af=ae if ae=='..'then af='Parent'end if af~=''then local ag
=_:FindFirstChild(af)if not ag then local ah=_.Parent if ah then ag=ah:
FindFirstChild(af)end end if ag then _=ag elseif ae~=ad and ae~='init'and ae~=
'init.server'and ae~='init.client'then i('Virtual script path "'..W..
'" not found',2)end end ad=ae end if _.ClassName~='ModuleScript'then i(Y,2)
elseif _==ab then i(Z,2)end return R(_)end return ac(p,W,...)end return T,U,V
end for aa,ab in j,J do D(R,ab)end return R(Q:GetChildren()[1])