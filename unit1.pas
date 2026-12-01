unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, TAGraph, TASeries, Forms, Controls, Graphics,
  Dialogs, ComCtrls, StdCtrls, ExtCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Chart1: TChart;
    Chart1LineSeries1: TLineSeries;
    Chart2: TChart;
    Chart2LineSeries1: TLineSeries;
    Chart3: TChart;
    Chart3LineSeries1: TLineSeries;
    Chart4: TChart;
    Chart4LineSeries1: TLineSeries;
    Edit1: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    Edit13: TEdit;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Edit17: TEdit;
    Edit18: TEdit;
    Edit19: TEdit;
    Edit2: TEdit;
    Edit20: TEdit;
    Edit21: TEdit;
    Edit22: TEdit;
    Edit23: TEdit;
    Edit24: TEdit;
    Edit25: TEdit;
    Edit26: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    GroupBox5: TGroupBox;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    Image1: TImage;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label2: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label3: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label4: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Memo1: TMemo;
    PageControl1: TPageControl;
    PageControl2: TPageControl;
    ProgressBar1: TProgressBar;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    RadioButton5: TRadioButton;
    RadioButton6: TRadioButton;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure RadioButton1Change(Sender: TObject);
    procedure RadioButton3Change(Sender: TObject);
    procedure RadioButton5Change(Sender: TObject);
  private

  public

  end;


var
  Form1: TForm1;
  D, S, L, E, z, n, R, Lam, LM, RO, Ne, Alfa, Dzeta, P0, T0, Pk, Tk: Real;
  Ov, Nv, Ct, Ht, Ot, Qn, MUt, DPs, DPt, Ps, Pt, Ts, Tt, DTs: Real;
  Vh, Vc, M0, M1, M2, M2R, Betta0, Pr, Tzal, Mzal, Pa, ettav, Msm, Va: Real;
  Ta, Pc, gamma, Ma, nc, Tc, Betta, Tz, Pz, Vz, A, C, ac, bc, az, bz: Real;
  delta, Vb, Pb, Tb, np, ettai, Pind, gi, Ni, am, bm, Pmp, Pe: Real;
  ettam, ettae, Cm, ge, Gpal, Ner, Md, L0: Real;
  Rgas, mGas, Work, PiDiag, mFuelCycle, Li: Real;
  i, k0, k1, k2, Fi: Integer;
  V, P, T, T1: Array [0..100] of Real;
  filename1: String;
  f1: TextFile;
  CurrentDateTime: TDateTime;

implementation

{$R *.lfm}

{ TForm1 }

function pow(u,y:Real):Real;
   begin
	  pow:=exp(y*ln(u));
   end;

procedure Indat;    // vvod ishodnyh dannyh
begin
   D:=StrToCurr(Form1.Edit1.Text);
   S:=StrToCurr(Form1.Edit2.Text);
   L:=StrToCurr(Form1.Edit3.Text);
   E:=StrToCurr(Form1.Edit4.Text);
   z:=StrToCurr(Form1.Edit5.Text);
   n:=StrToCurr(Form1.Edit6.Text);
   Ne:=StrToCurr(Form1.Edit7.Text);
   Alfa:=StrToCurr(Form1.Edit8.Text);
   Dzeta:=StrToCurr(Form1.Edit9.Text);
   if Form1.RadioButton1.Checked=true then RO:=StrToCurr(Form1.Edit11.Text);
   if Form1.RadioButton2.Checked=true then LM:=StrToCurr(Form1.Edit10.Text);
   Pk:=StrToCurr(Form1.Edit12.Text);
   P0:=StrToCurr(Form1.Edit13.Text);
   T0:=StrToCurr(Form1.Edit14.Text);
   Ov:=StrToCurr(Form1.Edit15.Text);
   Nv:=StrToCurr(Form1.Edit16.Text);
   Ct:=StrToCurr(Form1.Edit17.Text);
   Ht:=StrToCurr(Form1.Edit18.Text);
   Ot:=StrToCurr(Form1.Edit19.Text);
   Qn:=StrToCurr(Form1.Edit20.Text);
   if Form1.RadioButton1.Checked=true then MUt:=StrToCurr(Form1.Edit21.Text);
   DPs:=StrToCurr(Form1.Edit22.Text);
   DPt:=StrToCurr(Form1.Edit23.Text);
   nc:=StrToCurr(Form1.Edit24.Text);
   np:=StrToCurr(Form1.Edit25.Text);
   Md:=StrToCurr(Form1.Edit26.Text);
   //if Form1.radiobutton1.Checked=true then k0:=1 Else k0:=0;
end;

procedure TForm1.Button1Click(Sender: TObject); // Rozrahunok
label  mR;
begin
mR:ProgressBar1.Position:=0;
   k0:=0;
   Indat;
   Vh:=Pi*D*D*S/4; //Robochyy obʺyem tsylindra
   Vc:=Vh/(E-1); //Obʺyem kamery stysku
   R:=S/2;  //radius kryvoshypa
   Lam:=R/L;  //povorot kolinchastoho vala
   Fi:=0;
   For I:=0 To 72 Do   // Rozrahunok ob`emiv
   Begin
     V[i]:=Vc+Vh*(1-cos(Fi*Pi/180)+Lam/4*(1-cos(2*Fi*Pi/180)))/2; //Vidnosne peremishchennya porshnya
     Fi:=Fi+10;
     If Fi>360 Then Fi:=Fi-360;
   end;
   Chart1LineSeries1.Clear;
   Fi:=0;
   For I:=0 To 72 Do
   Begin
     Chart1LineSeries1.AddXY(Fi,v[i]*1000,floattostr(Fi));  // Stvorenna grafika ob`ema
     Fi:=Fi+10;
   end;
   M0:=1/Ov*(Ct/12+Ht/4-Ot/32); //Kharakterystyky horyuchoyi sumishi i produktu z·horyann
   if Form1.RadioButton1.Checked=true then M1:=Alfa*M0+1/MUt Else M1:=Alfa*M0;
   if Alfa<=1 Then M2R:=0 Else M2R:=0.21*M0*(Alfa-1);
   M2:=Ct/12+Ht/2+0.79*Alfa*M0+M2R;
   Betta0:=M2/M1; //Khimichnyy koefitsiyent
   L0:=(8/3*Ct+8*Ht-Ot)/0.23;
   //Tysk svizhoho zaryadu pered vpusknymy klapanamy
   If Form1.RadioButton3.Checked=true Then Ps:=Pk-DPs Else Ps:=P0-DPs; //dvyhuniv bez nadduvu i dlya dvyhuniv z nadduvom
   //Temperatura svizhoho zaryadu pered vpusknymy klapanamy
   If Form1.RadioButton4.Checked=true Then Ts:=T0+17 Else //dlya benzynovoho dvyhuna
       If Form1.RadioButton6.Checked=true Then Ts:=T0*pow((Pk/P0),((1.7-1)/1.7)) //dlya dyzelya 
       Else Ts:=T0*pow((Pk/P0),((1.7-1)/1.7))-0.6*(T0*pow((Pk/P0),((1.7-1)/1.7))-T0);
       //Tysk haziv za vypusknymy klapanamy,
   If Form1.RadioButton4.Checked=true Then Pt:=P0+DPt Else //dlya dvyhuna bez nadduvu
     If Pk<=0.15 Then Pt:=0.95*Pk Else //dlya dvyhuna z nadduvom
       If Pk<=0.25 Then Pt:=0.85*Pk Else 
         Pt:=0.78*Pk;
	 //Pokaznyky protsesu napovnennya
   Pr:=1.11*Pt;
   If Form1.RadioButton1.Checked=true Then Tzal:=1200 Else Tzal:=800;
   Mzal:=(Pr*Vc*1e6)/(8314*Tzal);
   If Form1.RadioButton3.Checked=true Then DTs:=10 Else DTs:=15;
   If n<=1000 Then Pa:=0.97*Ps Else Pa:=0.95*Ps;
   If Form1.RadioButton4.Checked=true Then ettav:=(E/(E-1))*(T0/(Ts+DTs))*Pa/P0*(1-1/E*pow((Pr/Pa),(1/1.4)))
                                      Else ettav:=(E/(E-1))*(Ts/(Ts+DTs))*Pa/Ps*(1-1/E*pow((Pr/Pa),(1/1.4)));
   If Form1.RadioButton3.Checked=true Then Msm:=(ettav*Ps*Vh*1e6)/(Ts*8314)
                                      Else Msm:=(ettav*P0*Vh*1e6)/(T0*8314);
   gamma:=Mzal/Msm;
   Ma:=Msm+Mzal;
   Ta:=(Ts+DTs+gamma*Tzal)/(1+gamma);
   // stysk
   //If Form1.RadioButton1.Checked=true Then nc:=1.34 Else nc:=1.37;
   Va:=V[18];
   Tc:=Ta*pow(E,(nc-1));
   Pc:=Pa*pow(E,nc);
   ProgressBar1.Position:=51;
   // zgorjannja
   Betta:=(Betta0+gamma)/(1+gamma);
   If Form1.RadioButton1.Checked=true Then Begin
    ac:=17.5+4*alfa; bc:=0.0036+0.0025*alfa;    //benzin
    az:=17.5+4*alfa; bz:=0.0036+0.0025*alfa;
    A:=az+4.15*(RO-1)/RO;
    C:=1/Betta*((Dzeta*(Qn-120000*(1-alfa)*M0))/((1+gamma)*M1)+(ac+bc/2*Tc)*Tc-4.15*(RO-1)*Tc)
   end Else Begin
     ac:=19.8; bc:=0.0042;         //diesel
     az:=19.8+1.63/alfa; bz:=0.0042+0.0018/alfa;
     A:=8.314+az;
     C:=1/Betta*(Dzeta*Qn/((1+gamma)*M1)+(ac+bc/2*Tc)*Tc+8.314*LM*Tc)
   end;
   Tz:=(sqrt(A*A+2*bz*C)-A)/bz;
   If Form1.RadioButton2.Checked=true Then RO:=(Betta*Tz)/(LM*Tc) Else LM:=(Betta*Tz)/(RO*Tc); //perevirka na dizel
   Pz:=LM*Pc;
   Vz:=RO*Vc;
   //rozshirennja
   delta:=E/RO;
   //If Form1.RadioButton1.Checked=true Then np:=1.21 Else np:=1.26;
   Pb:=Pz/(pow(delta,np));
   Tb:=Tz/(pow(delta,(np-1)));
   //diagramma
   For I:=0 To 18 Do P[i]:=Pa;
   For I:=19 To 35 Do P[i]:=Pa*pow((Va/V[i]),nc);
   P[36]:=(Pc+Pz)/2;
   P[37]:=Pz;
   For I:=38 To 54 Do P[i]:=Pz/pow((v[i]/Vz),np);
   For I:=55 To 72 Do P[i]:=Pr;

   //Temp
   Rgas:=287.0;      // Дж/(кг·К)
   mGas:=Pa*1e6*Va/(Rgas*Ta);
   for I := 0 to 72 do
   begin
   T1[I] := (P[I] * 1E6 * V[I]) / (mGas * Rgas);
   end;
   for I:=0 to 18 do
   T[I] := Ta;

   for I:=19 to 35 do
   T[I] := Ta * Pow(Va/V[I], nc-1);

   T[36] := Tc;
   T[37] := Tz;

   for I:=38 to 54 do
   T[I] := Tz / Pow(V[I]/Vz, np-1);

   for I:=55 to 72 do
   begin
   T[I] := Tb -(Tb-Ta)*(I-54)/(72-54);
   end;

   //Перевірка Рі
   Work := 0;

for i := 0 to 71 do
  Work := Work +
          (P[i]+P[i+1])/2 *
          (V[i+1]-V[i]);

Work := Work * 1e6; // Дж

PiDiag := Work / Vh / 1e6; // МПа

   //Graphic
   Chart2LineSeries1.Clear;
   Chart3LineSeries1.Clear;
   Fi:=0;
   For I:=0 To 72 Do
   Begin
     Chart2LineSeries1.AddXY(Fi,P[i],floattostr(Fi)); //diagramma p vid cuta nahily
     Chart3LineSeries1.AddXY(V[i], P[i], floattostr(V[i])); //diagrama zalejnosti p.v
     Fi:=Fi+10;
   end;
   Chart4LineSeries1.Clear;
   //Chart4LineSeries2.Clear;

   Fi:=0;
   for I:=0 to 72 do
   begin
   Chart4LineSeries1.AddXY(Fi,T[I]);
   //Chart4LineSeries2.AddXY(Fi,T1[I]);
   Fi:=Fi+10;
   end;

   //pokaznyky
   //If Form1.RadioButton1.Checked=true Then Pind:=Md*Pc/(E-1)*((1+LM)/2*(RO-1)+LM*RO/(np-1)*(1-1/(pow(delta,(np-1))))-1/(nc-1)*(1-1/(pow(E,(nc-1))))) Else
   //   Pind:=Md*Pc/(E-1)*(LM*(RO-1)+LM*RO/(np-1)*(1-1/(pow(delta,(np-1))))-1/(nc-1)*(1-1/(pow(E,(nc-1))))); //perevirka na dizel

   Li := PiDiag * 1e6 * Vh;   // Дж/цикл

   mFuelCycle := Msm / M1;    // кг/цикл

   ettai := Li / (mFuelCycle * Qn * 1000);

   Ni:=PiDiag*(Vh+Vc)*z*n*1000/(30*4);
   //ettai:=8.314/Qn*Pind*Ts/ettav/Ps*M1;
   //ettai:=(alfa*L0*Pind*Ta*0.287)/((Qn)*ettav*Pa);
   gi:=3600/(ettai*Qn);
   If Form1.RadioButton1.Checked=true Then If S/D<1 Then Begin
    am:=0.039; bm:=0.0132; End Else Begin
    am:=0.049; bm:=0.0152; End
    Else If Form1.RadioButton3.Checked=true Then Begin
     am:=0.103; bm:=0.0135; End Else Begin
       am:=0.103; bm:=0.0118;
    end;
   Cm:=S*n/30;
   Pmp:=am+bm*Cm;
   ettam:=1-Pmp/PiDiag;
   //If Form1.RadioButton1.Checked=true Then ettam:=0.82 Else
     //If Form1.RadioButton4.Checked=true Then ettam:=0.82 Else ettam:=0.86; //perevirka na nayavnist naduvu
   Pe:=PiDiag-Pmp;
   Ner:=Ni*ettam;
   ettae:=ettai*ettam;
   ge:=gi/ettam;
   Gpal:=ge*Ner;
   //If (Ner*100/Ne)>107 Then Begin
   // If Form1.RadioButton2.Checked=true Then LM:=LM+0.01 Else RO:=RO+0.01;
   // GoTo MR; End;
   //If (Ner*100/Ne)<93 Then Begin
   // If Form1.RadioButton2.Checked=true Then LM:=LM-0.01 Else RO:=RO-0.01;
   // GoTo MR; End;
   Memo1.Lines.Clear; //pokaz rezultativ
   if Form1.RadioButton1.Checked=true then Memo1.Lines.Add('Бензиновий двигун') Else Memo1.Lines.Add('Дизельний двигун');
   if Form1.RadioButton3.Checked=true then Memo1.Lines.Add('з наддувом') Else Memo1.Lines.Add('без наддуву');
   if Form1.RadioButton5.Checked=true then Memo1.Lines.Add('з охолодженням наддувного повітря') Else Memo1.Lines.Add('без охолодження наддувного повітря');
   Memo1.Lines.Add('D='+FloatToStr(D)+'m S='+FloatToStr(S)+'m');
   Memo1.Lines.Add('Vc='+FloatToStr(Vc)+'m3   Vh='+FloatToStr(Vh)+'m3');
   Memo1.Lines.Add('Va='+FloatToStr(Va)+'m3');
   Memo1.Lines.Add('M0='+FloatToStr(M0));
   Memo1.Lines.Add('M1='+FloatToStr(M1));
   Memo1.Lines.Add('M2='+FloatToStr(M2));
   Memo1.Lines.Add('Betta0='+FloatToStr(Betta0));
   Memo1.Lines.Add('Ps='+FloatToStr(Ps)+'МПа');
   Memo1.Lines.Add('Ts='+FloatToStr(Ts)+'K');
   Memo1.Lines.Add('Pt='+FloatToStr(Pt)+'K');
   Memo1.Lines.Add('Pr='+FloatToStr(Pr)+'МПа');
   Memo1.Lines.Add('Mzal='+FloatToStr(Mzal));
   Memo1.Lines.Add('Pa='+FloatToStr(Pa)+'МПа');
   Memo1.Lines.Add('ettav='+FloatToStr(ettav));
   Memo1.Lines.Add('Msm='+FloatToStr(Msm));
   Memo1.Lines.Add('Gamma='+FloatToStr(Gamma));
   Memo1.Lines.Add('Ma='+FloatToStr(Ma));
   Memo1.Lines.Add('Ta='+FloatToStr(Ta)+'К');
   Memo1.Lines.Add('Pc='+FloatToStr(Pc)+'МПа');
   Memo1.Lines.Add('Tc='+FloatToStr(Tc)+'K');
   Memo1.Lines.Add('Betta='+FloatToStr(Betta));
   Memo1.Lines.Add('Tz='+FloatToStr(Tz)+'К');
   Memo1.Lines.Add('Ro='+FloatToStr(RO));
   Memo1.Lines.Add('Lam='+FloatToStr(Lam));
   Memo1.Lines.Add('Pz='+FloatToStr(Pz)+'МПа');
   Memo1.Lines.Add('Vz='+FloatToStr(Vz)+'м3');
   Memo1.Lines.Add('delta='+FloatToStr(delta));
   Memo1.Lines.Add('Pb='+FloatToStr(Pb)+'МПа');
   Memo1.Lines.Add('Tb='+FloatToStr(Tb)+'K');
   Memo1.Lines.Add('_______________________');
   //Memo1.Lines.Add('Pind='+FloatToStr(Pind)+'МПа');
   Memo1.Lines.Add('PiDiag='+FloatToStr(PiDiag)+'МПа');
   Memo1.Lines.Add('Ni='+FloatToStr(Ni)+'кВт');
   Memo1.Lines.Add('ettai='+FloatToStr(ettai));
   Memo1.Lines.Add('gi='+FloatToStr(gi)+'кг/(кВт*год)');
   Memo1.Lines.Add('Pmp='+FloatToStr(Pmp)+'МПа');
   Memo1.Lines.Add('ettam='+FloatToStr(ettam));
   Memo1.Lines.Add('Pe='+FloatToStr(Pe)+'МПа');
   Memo1.Lines.Add('Ne='+FloatToStr(Ner)+'кВт');
   Memo1.Lines.Add('ettae='+FloatToStr(ettae));
   Memo1.Lines.Add('ge='+FloatToStr(ge)+'кг/(кВт*год)');
   Memo1.Lines.Add('Gpal='+FloatToStr(Gpal)+'кг/год');
   Memo1.Lines.Add('L0='+FloatToStr(L0)+' ');
   Fi:=0;
   Memo1.Lines.Add(' Fi       V                             P            T  ');
   For I:=0 To 72 Do Begin
     Memo1.Lines.Add(FloatToStr(Fi)+'  '+FloatToStr(V[i])+'  '+FloatToStr(P[i])+'  '+FloatToStr(T[i]));
     Fi:=Fi+10;
   end;
   ProgressBar1.Position:=100;
   Form1.Image1.Visible:=False;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Form1.Close;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  Showmessage('Програму розроблено на кафедрі ДГЕУ (ДВЗ) НТУ "ХПІ" Oleh Linkov (c). 2019-26. Версія 1.1');
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  AssignFile(f1, 'RezRas.txt');
  rewrite(f1);
  CurrentDateTime := Now;
   writeln(F1,DateTimeToStr(CurrentDateTime));
   if Form1.RadioButton1.Checked=true then writeln(F1,'Бензиновий двигун') Else writeln(F1,'Дизельний двигун');
   if Form1.RadioButton3.Checked=true then writeln(F1,'з наддувом') Else writeln(F1,'без наддуву');
   if Form1.RadioButton5.Checked=true then writeln(F1,'з охолодженням наддувного повітря') Else writeln(F1,'без охолодження наддувного повітря');
   writeln(F1,'D=',D:10:7,'m  S=',S:10:7);
   writeln(F1,'Vc=',Vc:10:7,'m3');
   writeln(F1,'Vh=',Vh:10:7);
   writeln(F1,'Va=',Va:10:7);
   writeln(F1,'M0=',M0:10:7);
   writeln(F1,'M1=',M1:10:7);
   writeln(F1,'M2=',M2:10:7);
   writeln(F1,'Betta0=',Betta0:10:7);
   writeln(F1,'Ps=',Ps:10:7,'МПа');
   writeln(F1,'Ts=',Ts:10:7,'К');
   writeln(F1,'Pt=',Pt:10:7,'МПа');
   writeln(F1,'Pr=',Pr:10:7,'МПа');
   writeln(F1,'Mzal=',Mzal:10:7);
   writeln(F1,'Pa=',Pa:10:7,'МПа');
   writeln(F1,'ettav=',ettav:10:7);
   writeln(F1,'Msm=',Msm:10:7);
   writeln(F1,'Gamma=',Gamma:10:7);
   writeln(F1,'Ma=',Ma:10:7);
   writeln(F1,'Ta=',Ta:10:7,'К');
   writeln(F1,'Pc=',Pc:10:7,'МПа');
   writeln(F1,'Tc=',Tc:10:7,'К');
   writeln(F1,'Betta=',Betta:10:7);
   writeln(F1,'Tz=',Tz:10:7,'К');
   writeln(F1,'Ro=',RO:10:7);
   writeln(F1,'Lam=',Lam:10:7);
   writeln(F1,'Pz=',Pz:10:7,'МПа');
   writeln(F1,'Vz=',Vz:10:7,'м3');
   writeln(F1,'Delta=',Delta:10:7);
   writeln(F1,'Pb=',Pb:10:7,'МПа');
   writeln(F1,'Tb=',Tb:10:7,'К');
   writeln(F1,'Pind=',Pind:10:7,'МПа');
   writeln(F1,'Ni=',Ni:10:7,'кВт');
   writeln(F1,'ettai=',ettai:10:7);
   writeln(F1,'gi=',gi:10:7,'г/(кВт*год)');
   writeln(F1,'Pmp=',Pmp:10:7,'МПа');
   writeln(F1,'ettam=',ettam:10:7);
   writeln(F1,'Pe=',Pe:10:7,'МПа');
   writeln(F1,'Ne=',Ner:10:7,'кВт');
   writeln(F1,'ettae=',ettae:10:7);
   writeln(F1,'ge=',ge:10:7,'г/(кВт*год)');
   writeln(F1,'Gpal=',Gpal:10:7,'г/год');
   writeln(F1,' Fi       V            P           T');
   Fi:=0;
   For I:=0 To 72 Do Begin
     writeln(F1,Fi:5,'  ',V[i]:10:7,'  ',P[i]:8:5,'  ',T[i]:8:2);
     Fi:=Fi+10;
   end;
   Form1.Image1.Visible:=True;
  CloseFile(f1);
end;

procedure TForm1.RadioButton1Change(Sender: TObject);
begin
   if radiobutton1.Checked=true then //benzin
   begin
    Form1.Edit1.Text:='0,095';
    Form1.Edit2.Text:='0,090';
    Form1.Edit3.Text:='0,150';
    Form1.Edit4.Text:='10';
    Form1.Edit5.Text:='4';
    Form1.Edit6.Text:='5000';
    Form1.Edit7.Text:='60';
    Form1.Edit8.Text:='1,05';
    Form1.Edit9.Text:='0,95';
    Form1.Edit10.Text:='-';
    Form1.Edit11.Text:='1,05';
    Form1.Edit17.Text:='0,855';
    Form1.Edit18.Text:='0,145';
    Form1.Edit19.Text:='0,0';
    Form1.Edit20.Text:='44000';
    Form1.Edit21.Text:='115';
    Form1.Edit24.Text:='1,34';
    Form1.Edit25.Text:='1,21';
    k0:=1;
    Form1.Image1.Visible:=False;
   end;
   if radiobutton2.Checked=true then   //diesel
   begin
    Form1.Edit1.Text:='0,120';
    Form1.Edit2.Text:='0,140';
    Form1.Edit3.Text:='0,250';
    Form1.Edit4.Text:='15';
    Form1.Edit5.Text:='4';
    Form1.Edit6.Text:='1800';
    Form1.Edit7.Text:='76';
    Form1.Edit8.Text:='1,9';
    Form1.Edit9.Text:='0,95';
    Form1.Edit10.Text:='2,0';
    Form1.Edit11.Text:='-';
    Form1.Edit17.Text:='0,870';
    Form1.Edit18.Text:='0,126';
    Form1.Edit19.Text:='0,004';
    Form1.Edit20.Text:='42500';
    Form1.Edit21.Text:='-';
    Form1.Edit24.Text:='1,37';
    Form1.Edit25.Text:='1,26';
    k0:=0;
    Form1.Image1.Visible:=False;
   end;
   k1:=0;
   k2:=0;
   ProgressBar1.Position:=0;
end;

procedure TForm1.RadioButton3Change(Sender: TObject);
begin
    if radiobutton3.Checked=true then begin k1:=1; Form1.GroupBox7.Visible:=True; Form1.Edit12.Visible:=True; end;
    if radiobutton4.Checked=true then begin k1:=0; Form1.GroupBox7.Visible:=False; end;
    ProgressBar1.Position:=0;
    Form1.Image1.Visible:=False;
end;

procedure TForm1.RadioButton5Change(Sender: TObject);
begin
    if radiobutton5.Checked=true then k2:=1;
    if radiobutton6.Checked=true then k2:=0;
    ProgressBar1.Position:=0;
    Form1.Image1.Visible:=False;
end;


end.

