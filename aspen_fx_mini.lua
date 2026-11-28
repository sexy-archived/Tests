-- ASPEN FX PACK (compact). Paste right after: pcall(Anim.extra, gui)
pcall(function()
local V,U,S,N=Vector2.new,UDim2.fromOffset,UDim2.fromScale,UDim2.new
local sin,cos,sqrt,atan2,deg,exp,clamp,pi,mx=math.sin,math.cos,math.sqrt,math.atan2,math.deg,math.exp,math.clamp,math.pi,math.max
local NK,CK=NumberSequenceKeypoint.new,ColorSequenceKeypoint.new
local G,Wh,rng,W,H="rbxasset://textures/ui/Glow.png",Color3.new(1,1,1),Random.new(),WIN_W,WIN_H
local function rr(a,b)return rng:NextNumber(a,b)end
local on,FX={},{lvl=1,snap=0,px=0,lean=0,sx=W/2,sy=H/2,sa=0,inset=36}
Core.FXPack=FX
pcall(function()FX.inset=game:GetService("GuiService"):GetGuiInset().Y end)
FX.dy=-FX.inset
local KS={"aurora","grid","shapes","net","brackets","bottom","comets","scan","shoot","trail","hover","burst","click","spot","float","stars","shimmer","title"}
for _,k in ipairs(KS)do on[k]=true end
local reg={}
local function tn(o,p,k)reg[#reg+1]={o,p,k};return o end
local function co(k)if k==1 then return T.Accent elseif k==2 then return T.AccentHi elseif k==3 then local h,s,v=T.Accent:ToHSV();return Color3.fromHSV((h+.14)%1,s,v)end return T.AccentHi:Lerp(Wh,.6)end
local function fr(p,z,pr,c)pr.BorderSizePixel=0;pr.ZIndex=z;pr.Active=false;return make(c or"Frame",pr,p)end
local function gl(p,z,sz,k,tr,ap)return tn(fr(p,z,{BackgroundTransparency=1,Image=G,AnchorPoint=ap or V(.5,.5),Size=sz,ImageTransparency=tr},"ImageLabel"),"ImageColor3",k)end
local function dt(p,z,s,k,tr)local f=tn(fr(p,z,{AnchorPoint=V(.5,.5),Size=U(s,s),BackgroundTransparency=tr or 0}),"BackgroundColor3",k);make("UICorner",{CornerRadius=UDim.new(1,0)},f);return f end
local function gd(p,tr,rot)make("UIGradient",{Name="NoTheme",Rotation=rot or 0,Transparency=NumberSequence.new(tr)},p)end
local function bx(p)return fr(p,1,{BackgroundTransparency=1,Size=S(1,1)})end
local function ly(n,z)return fr(win,z,{Name=n,BackgroundTransparency=1,Size=S(1,1),ClipsDescendants=true})end
local LB,LP,LM,LR,LT=ly("FXBack",12),ly("FXNet",13),ly("FXMot",17),ly("FXBord",104),ly("FXTop",110)
local LS={LB,LP,LM,LR,LT}
-- backdrop
local cA,bl=bx(LB),{}
for i=1,4 do bl[i]=gl(cA,1,U(W*.6,230),({1,2,3,1})[i],.8)end
local sp=gl(LB,3,U(340,340),2,1)
local cG,gv,gh=bx(LB),{},{}
for i=1,W//44+2 do gv[i]=tn(fr(cG,1,{BackgroundTransparency=.95,Size=U(1,H)}),"BackgroundColor3",1)end
for i=1,H//44+2 do gh[i]=tn(fr(cG,1,{BackgroundTransparency=.95,Size=U(W,1)}),"BackgroundColor3",1)end
local cS,sh=bx(LB),{}
for i=1,9 do local k,z=i%3,rr(16,48)
local f=fr(cS,2,{BackgroundTransparency=1,AnchorPoint=V(.5,.5),Size=U(z,z)})
if k==0 then make("UICorner",{CornerRadius=UDim.new(1,0)},f)elseif k==1 then make("UICorner",{CornerRadius=UDim.new(0,5)},f)end
tn(make("UIStroke",{Thickness=1.2,Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},f),"Color",i%2==0 and 2 or 1)
sh[i]={f=f,x=rr(0,W),y=rr(0,H),v=rr(5,14),w=rr(8,26),p=rr(0,6.28),s=rr(-25,25),r=rr(0,360)+(k==2 and 45 or 0)}end
local cN,nd,ln,NN=bx(LP),{},{},9
for i=1,NN+1 do nd[i]={f=dt(cN,2,i<=NN and 3 or 6,2,.3),x=rr(30,W-30),y=rr(30,H-30),vx=rr(-14,14),vy=rr(-14,14)}end
for a=1,NN+1 do for b=a+1,NN+1 do ln[#ln+1]={a=a,b=b,f=tn(fr(cN,1,{BackgroundTransparency=1,AnchorPoint=V(.5,.5),Size=U(0,1),Visible=false}),"BackgroundColor3",1)}end end
-- border
local cB,br=bx(LR),{}
for c=1,4 do local x,y=(c==2 or c==4)and 1 or 0,c>=3 and 1 or 0
local ap=V(x,y)
br[c]={x=x,y=y,h=tn(fr(cB,2,{AnchorPoint=ap,Size=U(22,2)}),"BackgroundColor3",2),v=tn(fr(cB,2,{AnchorPoint=ap,Size=U(2,22)}),"BackgroundColor3",2),g=gl(cB,1,U(80,80),1,.8,ap)}end
local cL=bx(LR)
local bg=gl(cL,1,U(W*1.05,70),1,.8,V(.5,1));bg.Position=N(.5,0,1,18)
local bn=tn(fr(cL,2,{AnchorPoint=V(0,1),Position=N(0,0,1,0),Size=N(1,0,0,2)}),"BackgroundColor3",1)
gd(bn,{NK(0,.9),NK(.2,.25),NK(.5,0),NK(.8,.25),NK(1,.9)})
local bs=tn(fr(cL,3,{AnchorPoint=V(.5,1),Size=U(150,3),Position=U(0,H)}),"BackgroundColor3",4)
gd(bs,{NK(0,1),NK(.5,0),NK(1,1)})
local pw,ph=W-2,H-2
local sx,sy,ar=pw-28,ph-28,pi*7
local PM=2*(sx+sy)+4*ar
local function pr(s)s=s%PM
if s<sx then return 15+s,1 end s=s-sx
if s<ar then local a=s/14;return pw-13+sin(a)*14,15-cos(a)*14 end s=s-ar
if s<sy then return 1+pw,15+s end s=s-sy
if s<ar then local a=s/14;return pw-13+cos(a)*14,ph-13+sin(a)*14 end s=s-ar
if s<sx then return pw-13-s,1+ph end s=s-sx
if s<ar then local a=s/14;return 15-sin(a)*14,ph-13+cos(a)*14 end s=s-ar
if s<sy then return 1,ph-13-s end s=s-sy
local a=s/14;return 15-cos(a)*14,15-sin(a)*14 end
local cC,cm=bx(LR),{}
for c=1,2 do local o={s=(c-1)*PM/2,v=c==1 and 300 or 230,d=c==1 and 1 or -1,g=gl(cC,1,U(38,38),c==1 and 2 or 3,.35),q={}}
for k=0,13 do o.q[k+1]=dt(cC,16-k,k==0 and 6 or mx(1.5,5*(1-k/14)),k==0 and 4 or(c==1 and 2 or 3),k==0 and 0 or .15+.85*k/14)end cm[c]=o end
-- motion
local cK=bx(LM)
local sc=tn(fr(cK,1,{Size=U(W,80)}),"BackgroundColor3",1);gd(sc,{NK(0,1),NK(.88,.9),NK(1,.6)},90)
local sl=tn(fr(cK,2,{Size=U(W,1),BackgroundTransparency=.3}),"BackgroundColor3",2);gd(sl,{NK(0,1),NK(.5,0),NK(1,1)})
local cH,st=bx(LM),{}
for i=1,3 do local f=fr(cH,2,{BackgroundColor3=Wh,AnchorPoint=V(.5,.5),Size=U(120,2),Visible=false});gd(f,{NK(0,1),NK(1,0)})
st[i]={f=f,h=fr(cH,3,{BackgroundTransparency=1,Image=G,ImageColor3=Wh,AnchorPoint=V(.5,.5),Size=U(18,18),Visible=false},"ImageLabel"),al=false,w=rr(.5,3)}end
local cT,pt,pi_=bx(LT),{},0
for i=1,40 do pt[i]={g=fr(cT,1,{BackgroundTransparency=1,Image=G,AnchorPoint=V(.5,.5),Size=U(20,20),ImageTransparency=1,Visible=false},"ImageLabel"),d=fr(cT,2,{BackgroundColor3=Wh,AnchorPoint=V(.5,.5),Size=U(6,6),Visible=false})}end
local function em(x,y,vx,vy,l,z,c)for _=1,40 do pi_=pi_%40+1;local p=pt[pi_]
if not p.a then p.a,p.x,p.y,p.vx,p.vy,p.t,p.l,p.z,p.r,p.s=true,x,y,vx,vy,0,l,z,rr(0,90),rr(-240,240)
p.g.ImageColor3=c;p.d.BackgroundColor3=rng:NextInteger(1,3)==1 and Wh or c;p.g.Visible=true;p.d.Visible=true;return end end end
-- interaction
local ol=make("Frame",{Name="FXHover",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Active=false,Visible=false,Size=U(10,10)},gui)
local oc=make("UICorner",{CornerRadius=UDim.new(0,6)},ol)
local os_=make("UIStroke",{Color=Wh,Thickness=1.6,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},ol)
local og=make("UIGradient",{Name="NoTheme"},os_)
local ogl=gl(ol,1,N(1,46,1,46),1,1);ogl.Position=S(.5,.5)
local O={a=0,x=0,y=0,w=0,h=0,tm=0}
local function inR(o,x,y)local p,s=o.AbsolutePosition,o.AbsoluteSize;return x>=p.X and y>=p.Y and x<=p.X+s.X and y<=p.Y+s.Y end
local function pick(mx_,my,k)
for _,qy in ipairs({my-FX.inset,my})do
local ok,l=pcall(function()return PG:GetGuiObjectsAtPosition(mx_,qy)end)
if ok and l then for _,o in ipairs(l)do
if(o:IsA("GuiButton")or o:IsA("TextBox"))and o.Visible and o:IsDescendantOf(win)then
local s=o.AbsoluteSize
if s.X>6 and s.Y>6 and s.X<W*k*.9 and s.Y<110*k then
local a,b=inR(o,mx_,my),inR(o,mx_,my-FX.inset)
if a or b then if a and not b then FX.dy=0 elseif b and not a then FX.dy=-FX.inset end return o end end end end end end end
local function toL(x,y)local k=win.AbsoluteSize.X/W;if k<.05 then k=1 end;local p=win.AbsolutePosition;return(x-p.X)/k,(y+FX.dy-p.Y)/k,k end
local TI=TweenInfo.new
local function tw(o,d,s,pp)TweenService:Create(o,TI(d,s,Enum.EasingDirection.Out),pp):Play()end
local function burst()
if Core.reduceMotion then return end
FX.snap=1;FX.bt=0
if on.burst then local pos=holder.Position
for i=1,3 do task.delay((i-1)*.09,function()if not gui.Parent then return end
local r=make("Frame",{Name="FXRing",BackgroundTransparency=1,BorderSizePixel=0,AnchorPoint=V(.5,.5),Position=pos,Size=U(40,40),ZIndex=3,Active=false},gui)
make("UICorner",{CornerRadius=UDim.new(1,0)},r)
local s=make("UIStroke",{Color=i==2 and T.AccentHi or T.Accent,Thickness=4-i,Transparency=.15,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},r)
local d=1300+i*160
tw(r,.95,Enum.EasingStyle.Quart,{Size=U(d,d)});tw(s,.95,Enum.EasingStyle.Quad,{Transparency=1})
task.delay(1.05,function()r:Destroy()end)end)end
local b=make("ImageLabel",{Name="FXBloom",BackgroundTransparency=1,Image=G,ImageColor3=T.Accent,ImageTransparency=.35,AnchorPoint=V(.5,.5),Position=pos,Size=U(300,240),ZIndex=0,Active=false},gui)
tw(b,.85,Enum.EasingStyle.Quad,{Size=U(W*1.9,H*1.9),ImageTransparency=1});task.delay(.9,function()b:Destroy()end)end
local f=make("Frame",{Name="FXFlash",BackgroundColor3=T.AccentHi:Lerp(Wh,.55),BackgroundTransparency=.5,BorderSizePixel=0,Size=S(1,1),ZIndex=3,Active=false},LT)
tw(f,.6,Enum.EasingStyle.Quad,{BackgroundTransparency=1});task.delay(.65,function()f:Destroy()end)end
FX.burst=burst
win:GetPropertyChangedSignal("Visible"):Connect(function()if win.Visible then burst()end end)
track(UIS.InputBegan:Connect(function(i)
local u=i.UserInputType
if u~=Enum.UserInputType.MouseButton1 and u~=Enum.UserInputType.Touch then return end
if not on.click or Core.reduceMotion or not win.Visible or win.GroupTransparency>.6 then return end
local x,y
if u==Enum.UserInputType.Touch then x,y=i.Position.X,i.Position.Y+FX.inset else local m=UIS:GetMouseLocation();x,y=m.X,m.Y end
local lx,ly=toL(x,y)
if lx<0 or ly<0 or lx>W or ly>H then return end
local r=make("Frame",{BackgroundTransparency=1,BorderSizePixel=0,AnchorPoint=V(.5,.5),Position=U(lx,ly),Size=U(8,8),ZIndex=4,Active=false},LT)
make("UICorner",{CornerRadius=UDim.new(1,0)},r)
local s=make("UIStroke",{Color=T.AccentHi,Thickness=1.6,Transparency=.1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},r)
tw(r,.5,Enum.EasingStyle.Quad,{Size=U(90,90)});tw(s,.5,Enum.EasingStyle.Quad,{Transparency=1});task.delay(.55,function()r:Destroy()end)
for _=1,8 do local a,v=rr(0,2*pi),rr(60,150);em(lx,ly,cos(a)*v,sin(a)*v,rr(.35,.65),rr(4,7),co(rng:NextInteger(2,4)))end end))
-- home banner
local HH,bn_=Core.HomeHead,{st={}}
if HH and HH.Parent then
bn_.c=fr(HH,6,{BackgroundTransparency=1,Size=S(1,1)})
for i=1,16 do
local c=fr(bn_.c,1,{BackgroundTransparency=1,AnchorPoint=V(.5,.5),Position=N(i<=12 and rr(.42,.97)or rr(.05,.4),0,rr(.08,.9),0),Size=U(12,12)})
bn_.st[i]={c=c,h=fr(c,2,{BackgroundColor3=Wh,AnchorPoint=V(.5,.5),Position=S(.5,.5),Size=N(1,0,0,1)}),v=fr(c,2,{BackgroundColor3=Wh,AnchorPoint=V(.5,.5),Position=S(.5,.5),Size=N(0,1,1,0)}),g=gl(c,1,N(2.6,0,2.6,0),2,.7),p=rr(0,6.28),s=rr(1.2,3),b=rr(7,13)}
bn_.st[i].g.Position=S(.5,.5)end
local function band(w,pk)local f=fr(HH,9,{BackgroundColor3=Wh,AnchorPoint=V(.5,.5),Size=U(w,320),Rotation=18,Visible=false,Position=N(-.3,0,.5,0)});gd(f,{NK(0,1),NK(.5,pk),NK(1,1)});return f end
bn_.m1,bn_.m2=band(110,.8),band(24,.62)
bn_.gl=gl(HH,3,U(300,200),2,.75,V(1,.5));bn_.gl.Position=N(1,-10,.5,0)
for _,c in ipairs(HH:GetChildren())do if c:IsA("TextLabel")and c.Text=="aspen.gg"then bn_.tg=c:FindFirstChildOfClass("UIGradient")end end end
local art=Core.HomeArt
local ab=art and art.Position
-- main loop
local LV={Low=.45,High=.75,Insane=1}
local t,lx0,ly0=0
local function sv(c,k)local v=on[k]==true;if c.Visible~=v then c.Visible=v end;return v end
local function step(dt_)
local dt=math.min(dt_,.05)
local sa=not Core.reduceMotion
for _,L in ipairs(LS)do if L.Visible~=sa then L.Visible=sa end end
if not(sa and win.Visible and win.GroupTransparency<.97)then if ol.Visible then ol.Visible=false;O.a=0 end return end
t=t+dt
local lv=(LV[Core.fxLevel or"Insane"]or 1)*FX.lvl
local m=IS_MOBILE and V(-9999,-9999)or UIS:GetMouseLocation()
local lx,ly,k=toL(m.X,m.Y)
local ins=not IS_MOBILE and lx>=0 and ly>=0 and lx<=W and ly<=H
FX.px=FX.px+((ins and clamp((lx/W-.5)*2,-1,1)or 0)-FX.px)*(1-exp(-4*dt))
local py=ins and clamp((ly/H-.5)*2,-1,1)or 0
if sv(cA,"aurora")then for i,b in ipairs(bl)do local s=1+.12*sin(t*.5+i)
b.Position=U(W*(.15+.23*(i-1))+sin(t*.23+i*1.9)*W*.14-FX.px*14*i,H*(.25+.17*((i*2)%4))+cos(t*.31+i*1.3)*H*.12-py*10*i)
b.Size=U(W*.6*s,230*s);b.ImageTransparency=1-(.17+.05*sin(t*.7+i*1.4))*lv end end
if sv(sp,"spot")then FX.sa=FX.sa+((ins and 1 or 0)-FX.sa)*(1-exp(-8*dt))
if ins then local f=1-exp(-10*dt);FX.sx=FX.sx+(lx-FX.sx)*f;FX.sy=FX.sy+(ly-FX.sy)*f end
sp.Position=U(FX.sx,FX.sy);sp.ImageTransparency=1-.14*FX.sa*lv end
if sv(cG,"grid")then local ox,oy=(t*5)%44,(t*3)%44
for i,f in ipairs(gv)do local x=(i-1)*44-ox;local w=sin(x/110-t*1.1);f.Position=U(x,0);f.BackgroundTransparency=1-(.05+.07*(w>0 and w*w or 0))*lv end
for j,f in ipairs(gh)do local y=(j-1)*44-oy;local w=sin(y/90+t*.9);f.Position=U(0,y);f.BackgroundTransparency=1-(.05+.06*(w>0 and w*w or 0))*lv end end
if sv(cS,"shapes")then for _,s in ipairs(sh)do s.y=s.y-s.v*dt
if s.y<-50 then s.y=H+50;s.x=rr(0,W)end
s.f.Position=U(s.x+sin(t*.6+s.p)*s.w,s.y);s.f.Rotation=s.r+s.s*t end end
if sv(cN,"net")then local nn=ins and NN+1 or NN
for i=1,NN do local n=nd[i];n.x=n.x+n.vx*dt;n.y=n.y+n.vy*dt
if n.x<8 or n.x>W-8 then n.vx=-n.vx;n.x=clamp(n.x,8,W-8)end
if n.y<8 or n.y>H-8 then n.vy=-n.vy;n.y=clamp(n.y,8,H-8)end
n.f.Position=U(n.x,n.y)end
local c=nd[NN+1];c.f.Visible=ins
if ins then c.x,c.y=lx,ly;c.f.Position=U(lx,ly)end
for _,L in ipairs(ln)do local f=L.f
if L.b<=nn then local A,B=nd[L.a],nd[L.b];local dx,dy=B.x-A.x,B.y-A.y;local d=sqrt(dx*dx+dy*dy)
local ic=L.b==NN+1;local md=ic and 170 or 125
if d<md then f.Visible=true;f.Size=U(d,1);f.Position=U((A.x+B.x)/2,(A.y+B.y)/2);f.Rotation=deg(atan2(dy,dx))
f.BackgroundTransparency=1-(1-d/md)*(ic and .55 or .32)*lv else f.Visible=false end
else f.Visible=false end end end
FX.snap=mx(0,FX.snap-dt*2.2)
if sv(cB,"brackets")then local n=8+FX.snap*30
for c,b in ipairs(br)do local p=.5+.5*sin(t*2.2+c*1.2)
local pos=N(b.x,b.x==0 and n or-n,b.y,b.y==0 and n or-n)
b.h.Position=pos;b.v.Position=pos;b.g.Position=pos
local tr=mx(.05+.3*(1-p)-FX.snap,0);b.h.BackgroundTransparency=tr;b.v.BackgroundTransparency=tr
b.g.ImageTransparency=1-(.14+.1*p+FX.snap*.3)*lv end end
if sv(cL,"bottom")then bg.ImageTransparency=1-(.2+.1*sin(t*1.6))*lv;bs.Position=U(((t*.28)%1.3-.15)*W,H)end
if sv(cC,"comets")then for _,c in ipairs(cm)do c.s=c.s+c.v*dt
for q=1,14 do local x,y=pr(c.s-c.d*(q-1)*6.5);c.q[q].Position=U(x,y)end
local x,y=pr(c.s);c.g.Position=U(x,y)end end
if sv(cK,"scan")then local ph_=(t/6)%1.25
if FX.bt then FX.bt=FX.bt+dt/.7;if FX.bt>=1 then FX.bt=nil else ph_=FX.bt end end
sc.Visible=ph_<=1;sl.Visible=ph_<=1
if ph_<=1 then local y=ph_*(H+80)-80;sc.Position=U(0,y);sl.Position=U(0,y+79)end end
if sv(cH,"shoot")then for _,s in ipairs(st)do
if not s.al then s.w=s.w-dt
if s.w<=0 then s.al=true;s.a=0;s.l=rr(.7,1.1);s.an=math.rad(rr(18,38));s.x,s.y=rr(-20,W*.7),rr(-10,H*.4);s.sp=rr(480,720);s.f.Rotation=deg(s.an);s.f.Visible=true;s.h.Visible=true end
else s.a=s.a+dt;local u=s.a/s.l
if u>=1 then s.al=false;s.f.Visible=false;s.h.Visible=false;s.w=rr(1.2,4)/mx(lv,.2)
else s.x=s.x+cos(s.an)*s.sp*dt;s.y=s.y+sin(s.an)*s.sp*dt;local fd=sin(u*pi)
s.f.Position=U(s.x-cos(s.an)*60,s.y-sin(s.an)*60);s.h.Position=U(s.x,s.y)
s.f.BackgroundTransparency=1-fd;s.h.ImageTransparency=1-fd*.8 end end end end
if on.trail and ins then if not lx0 then lx0,ly0=lx,ly end
local dx,dy=lx-lx0,ly-ly0;local d=sqrt(dx*dx+dy*dy)
if d>5 then local n=clamp(math.floor(d/9)+1,1,3)
for q=1,n do local f=q/n;em(lx0+dx*f,ly0+dy*f,rr(-14,14),rr(-10,16),rr(.5,.9)*(.6+.4*lv),rr(5,9),co(rng:NextInteger(2,4)))end
lx0,ly0=lx,ly end else lx0=nil end
for _,p in ipairs(pt)do if p.a then p.t=p.t+dt
if p.t>=p.l then p.a=false;p.g.Visible=false;p.d.Visible=false
else local u=p.t/p.l;p.x=p.x+p.vx*dt;p.y=p.y+p.vy*dt;p.vy=p.vy+40*dt;p.vx=p.vx*(1-1.5*dt)
local s=p.z*(.4+.6*(1-u))
p.d.Position=U(p.x,p.y);p.d.Size=U(s,s);p.d.Rotation=45+p.r+p.s*p.t;p.d.BackgroundTransparency=u*u
p.g.Position=U(p.x,p.y);p.g.Size=U(s*3.5,s*3.5);p.g.ImageTransparency=.55+.45*u end end end
local tg=O.tg
if on.hover and not IS_MOBILE and ins then O.tm=O.tm+dt
if O.tm>=.04 then O.tm=0;tg=pick(m.X,m.Y,k);O.tg=tg end
else tg=nil;O.tg=nil end
if tg and not tg:IsDescendantOf(win)then tg=nil;O.tg=nil end
if tg then local p,s=tg.AbsolutePosition,tg.AbsoluteSize
local tx,ty,tw_,th=p.X-2,p.Y-2,s.X+4,s.Y+4
if O.a<.05 then O.x,O.y,O.w,O.h=tx,ty,tw_,th
else local f=1-exp(-20*dt);O.x=O.x+(tx-O.x)*f;O.y=O.y+(ty-O.y)*f;O.w=O.w+(tw_-O.w)*f;O.h=O.h+(th-O.h)*f end
if O.last~=tg then O.last=tg
local c=tg:FindFirstChildOfClass("UICorner")or(tg.Parent and tg.Parent:FindFirstChildOfClass("UICorner"))
local rp=c and(c.CornerRadius.Offset*k+c.CornerRadius.Scale*math.min(s.X,s.Y))or 6*k
oc.CornerRadius=UDim.new(0,math.min(rp+2,40))end end
O.a=O.a+((tg and 1 or 0)-O.a)*(1-exp(-14*dt))
if O.a>.02 then ol.Visible=true;ol.Position=U(O.x,O.y);ol.Size=U(O.w,O.h)
os_.Transparency=1-.9*O.a;ogl.ImageTransparency=1-.3*O.a*lv;og.Rotation=(t*140)%360
elseif ol.Visible then ol.Visible=false end
if HH and HH.Parent then local pg=HH.Parent
if not(pg:IsA("GuiObject")and not pg.Visible)then
if bn_.c and sv(bn_.c,"stars")then for _,s in ipairs(bn_.st)do
local v=.5+.5*sin(t*s.s+s.p);v=v*v;local z=s.b*(.35+.85*v)
s.c.Size=U(z,z);s.c.Rotation=t*18+s.p*30;s.h.BackgroundTransparency=1-v*.9;s.v.BackgroundTransparency=1-v*.9;s.g.ImageTransparency=1-(.1+.45*v)*lv end end
if bn_.m1 then local u=(t%5.2)/1.5
if on.shimmer and u<=1 then local e=u*u*(3-2*u)
bn_.m1.Visible=true;bn_.m2.Visible=true;bn_.m1.Position=N(-.2+1.4*e,0,.5,0);bn_.m2.Position=N(-.15+1.4*e,0,.5,0)
else bn_.m1.Visible=false;bn_.m2.Visible=false end end
if bn_.gl then bn_.gl.ImageTransparency=1-(.22+.08*sin(t*1.3))*lv end
if bn_.tg and on.title then bn_.tg.Offset=V(sin(t*.9)*.3,0)end
art=Core.HomeArt
if art and art.Parent then if not ab then ab=art.Position end
if on.float then local tgt=0;local bp,bs=HH.AbsolutePosition,HH.AbsoluteSize
if not IS_MOBILE and inR(HH,m.X,m.Y+FX.dy)then tgt=clamp((m.X-(bp.X+bs.X/2))/mx(bs.X/2,1),-1,1)*5 end
FX.lean=FX.lean+(tgt-FX.lean)*(1-exp(-6*dt))
art.Position=N(ab.X.Scale,ab.X.Offset+sin(t*.6)*3,ab.Y.Scale,ab.Y.Offset+sin(t*1.05)*5)
art.Rotation=sin(t*.8)*2.2+FX.lean end end end end end
local fl,cn=0
cn=RunService.RenderStepped:Connect(function(d)
if Core.unloaded or not gui.Parent then cn:Disconnect()return end
local ok,e=pcall(step,d)
if ok then fl=0 else fl=fl+1
if fl==1 then warn("[Aspen] fx: "..tostring(e))end
if fl>30 then cn:Disconnect();for _,L in ipairs(LS)do L.Visible=false end;ol.Visible=false end end end)
track(cn)
onAccent(function()
for _,r in ipairs(reg)do pcall(function()r[1][r[2]]=co(r[3])end)end
pcall(function()og.Color=ColorSequence.new({CK(0,T.Accent),CK(.35,T.AccentHi),CK(.5,Wh),CK(.65,T.AccentHi),CK(1,T.Accent)})
if bn_.tg then bn_.tg.Color=ColorSequence.new(Wh,T.AccentHi)end end)end)
pcall(function()local fs=addSub(mSet,"Effects","Menu effects.")
for _,k in ipairs(KS)do fs.Toggle(k:sub(1,1):upper()..k:sub(2),true,function(v)on[k]=v==true end)end
fs.Slider("FX Intensity %",20,100,100,function(v)FX.lvl=v/100 end,1)end)
end)
