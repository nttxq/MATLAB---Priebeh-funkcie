clc
clear all
close all
% moje VUT ID - 294585

%% DOSADENIE ČÍSIEL DO ROVNICE
A=2;
B=9;
C=4;
D=5;
E=8;
F=5;

syms x 
fh(x)=((B+5)/(x+C+2))+((D+5)/(x-E-2))+((F+1)/10)*x

% výsledok po dosadení:
f(x)=14/(x+6)+10/(x-10)+(3/5)*x

%% 1
% DEFINIČNÝ OBOR FUNKCIE 
% - menovatel sa nesmie rovnať 0
menovatel1=x+6;
menovatel2=x-10;
riesenie1=solve(menovatel1) % -6
riesenie2=solve(menovatel2) % 10
% D(f) = R \ {-6,10}

% PRIESEČNÍKY
% Py [0,?], Priesečník s osou y
% dosadenie za x hodnotu 0
Py=f(0) % Py[0, 4/3]

% výpočet x hodnôt, keď funkciu položíme = 0:
% výpočet priesečníkov s osou x
Px=solve(f)
suradnice=double(Px) % prevod hodnoty
% Px [8.3257,0] <-- zvyšok obsahuje imaginárnu jednotku (i)

% PÁRNOSŤ / NEPÁRNOSŤ 
% vzorec: f(-x)=f(x) --> párna (sudá)
% vzorec: f(-x)=-f(x) --> nepárna (lichá)
% isequal robí to, že položime funkcie do rovnosti
parna=isequal(f(-x),f(x)) % 0
neparna=isequal(f(-x),-f(x)) % 0
% --> funkcia nie je ani párna ani nepárna

% KDE JE FUNKCIA NAD A POD OSOU
% intervaly: (-inf,-6)a (-6,8.3257) a (8.3257,10) a (10,inf)
% dosadenie čísiel do intervalov:
viemf=f([-7 0 9 11])
viemf=double(viemf)
% z toho vyplýva:
% f(x) < 0: (-inf,-6) a (8.3257,10) - pod osou
% f(x) > 0: (-6,8.3257) a (10,inf) - nad osou
% f(x) = 0: x = 8.3257 - priesečník

%% 2
% PRVÁ DERIVÁCIA
f(x)=14/(x+6)+10/(x-10)+(3/5)*x;
df(x)=diff(f) % výsledok derivácie: - 14/(x + 6)^2 - 10/(x - 10)^2 + 3/5

stac=solve(df) % deriváciu položíme nule
stac=double(stac)
% stacionárne body: 14.2044, -10.9251, 5.5016, -0.7809
% + body -6, 10
% číselná os: -10.9251 < -6 < -0.7809 < 5.5016 < 10 < 14.2044

% MONOTÓNNOSŤ
viemdf=df([-11 -7 -1 0 6 11 15])
znamienka=double(viemdf)
% hodnoty: 0.0173 -13.4346 -0.0426  0.1111 -0.1222  -9.4484  0.1683
% z toho vyplýva:
% f(x) rastie na intervaloch: (-inf,-10.9251) a (-0.7809, 5.5016) a (14.2044, inf)
% f(x) klesá na intervaloch: (-10.9251,-6) a (-6,-0.7809) a (5.5016,10) a (10,14.2044)

% LOKÁLNE EXTRÉMY
% dosadenie stacionárnych bodov do pôvodnej funkcie
Y1=f(-10.9251)
Y1=double(Y1)

Y2=f(-0.7809)
Y2=double(Y2)

Y3=f(5.5016)
Y3=double(Y3)

Y4=f(14.2044)
Y4=double(Y4)

% lokálne maximá:
M1=[-10.9251, Y1]; % M1=[-10.9251, -9.8755];
M2=[5.5016, Y3]; % M2=[5.5016, 2.2952]
% lokálne minimá
m1=[-0.7809, Y2]; % m1=[-0.7809, 1.2863]
m2=[14.2044, Y4]; % m2=[14.2044, 11.5940]

%% 3
% DRUHÁ DERIVÁCIA
ddf(x)=diff(df)
% výpočet x v druhej derivácii
nuladd=solve(ddf)
nuladd=double(nuladd)
% koreň: 2.4482
% dosadíme do pôvodnej funckie
inflx=f(2.4482)
inflx=double(inflx)
% inflexný bod:
I=[2.4482, 1.8019];

% KDE JE KONKÁVNA / KONVEXNÁ ?
% 4 intervaly: (-inf,-6)U(-6,2.4482)U(2.4482,10)U(10,inf)
viemddf=ddf([-7 0 5 11])
viemddf=double(viemddf)
% je konvexná na intervale: (-6,2.4482)U(10,inf)
% je konkávna na intervale: (-inf,-6)U(2.4482,10)

%% 4
% ASYMPTOTY
% zvislé:
L1=limit(f,x,-6,"left") % -inf
L2=limit(f,x,-6,"right") % inf

L3=limit(f,x,10,"left") % -inf
L4=limit(f,x,10,"right") % inf
% funkcia sa pri priblizovani k asymptote x = -6 zlava znizuje a sprava zvysuje
% body x = -6, x = 10 sú zvislé asymptoty

% so smernicou:
k=limit(f/x,x,inf) % 3/5
q=limit(f-k*x,inf) % 0
yAsymptota=k*x+q
% teda y = (3/5)x

%% 5
% GRAF
% vykreslenie funkcie po intervaloch
% intervaly: (-15,-6)U(-6,10)U(10,15)
hold on
fplot(f(x),[-15 -6.01],'Color',[0.549 0 0.51])
fplot(f(x),[-5.99 9.99],'Color',[0.722 0.337 0.694])
fplot(f(x),[10.01 15],'Color',[0.949 0.694 0.933])
% x a y os
xline(0,'w-')
yline(0,'w-')
% zvisla asymptota
xline(-6,'b--')
xline(10,'b--')
% so smernicou
xAs=linspace(-15,15,100);
yAs=(3/5)*xAs;
plot(xAs,yAs,'b--')
% lokálne extrémy
% čísla 1 a 2 vyjadruju vektor čiže: M1[čislo1, číslo2]
plot(M1(1),M1(2),'rx','MarkerSize',10)
plot(M2(1),M2(2),'rx','MarkerSize',10)
plot(m1(1),m1(2),'rx','MarkerSize',10)
plot(m2(1),m2(2),'rx','MarkerSize',10)
% inflexný bod
plot(I(1),I(2),'gx','MarkerSize',10)
% Popis grafu
title('Priebeh funkcie')
xlabel('x')
ylabel('y')
legend('f(x)','f(x)','f(x)','os x','os y','Zvislá asymptota x=-6','Zvislá asymptota x=10','Asymptota so smernicou','Lokálne maximum','Lokálne maximum','Lokálne minimum','Lokálne minimum','Inflexný bod')
xlim([-15,15])
ylim([-20,20])

