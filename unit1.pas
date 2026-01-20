unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs,
  StdCtrls, ExtCtrls, Menus,windows,  DateUtils;

type

  { TClockForm }

  TClockForm = class(TForm)
    clkDay: TLabel;
    clkDate: TLabel;
    clkTime: TLabel;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    PopupMenu1: TPopupMenu;
    Timer1: TTimer;
    initTimer: TTimer;
    TrayIcon1: TTrayIcon;
    procedure FormCreate(Sender: TObject);
    procedure initTimerTimer(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure MenuItem6Click(Sender: TObject);
    procedure MenuItem7Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    function getTimeString(num: string) : string;


  private
         Time:TDateTime;
         timeString: string;
  public

  end;

var
  ClockForm: TClockForm;
  LongDayNames: array[0..7] of string =('Saturday','Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday');

implementation

{$R *.lfm}

{ TClockForm }

function TClockForm.getTimeString(num: string) : string;
begin
     case num of
          '00' : Result := 'Hundred Hours' ;
          '01' : Result := 'Zero One' ;
          '02' : Result := 'Zero Two' ;
          '03' : Result := 'Zero Three' ;
          '04' : Result := 'Zero Four' ;
          '05' : Result := 'Zero Five' ;
          '06' : Result := 'Zero Six' ;
          '07' : Result := 'Zero Seven' ;
          '08' : Result := 'Zero Eight' ;
          '09' : Result := 'Zero Nine' ;
          '10' : Result := 'Ten' ;
          '11' : Result := 'Eleven' ;
          '12' : Result := 'Twelve' ;
          '13' : Result := 'Thirteen' ;
          '14' : Result := 'Fourteen' ;
          '15' : Result := 'Fifteen' ;
          '16' : Result := 'Sixteen' ;
          '17' : Result := 'Seventeen' ;
          '18' : Result := 'Eigthteen' ;
          '19' : Result := 'Nineteen' ;
          '20' : Result := 'Twenty' ;
          '21' : Result := 'Twenty one' ;
          '22' : Result := 'Twenty two' ;
          '23' : Result := 'Twenty three' ;
          '24' : Result := 'Twenty four' ;
          '25' : Result := 'Twenty five' ;
          '26' : Result := 'Twenty six' ;
          '27' : Result := 'Twenty seven' ;
          '28' : Result := 'Twenty eight' ;
          '29' : Result := 'Twenty nine' ;
          '30' : Result := 'Thirty' ;
          '31' : Result := 'Thirty one' ;
          '32' : Result := 'Thirty two' ;
          '33' : Result := 'Thirty three' ;
          '34' : Result := 'Thirty four' ;
          '35' : Result := 'Thirty five' ;
          '36' : Result := 'Thirty six' ;
          '37' : Result := 'Thirty seven' ;
          '38' : Result := 'Thirty eight' ;
          '39' : Result := 'Thirty nine' ;
          '40' : Result := 'Forty' ;
          '41' : Result := 'Forty one' ;
          '42' : Result := 'Forty two' ;
          '43' : Result := 'Forty three' ;
          '44' : Result := 'Forty four' ;
          '45' : Result := 'Forty five' ;
          '46' : Result := 'Forty six' ;
          '47' : Result := 'Forty seven' ;
          '48' : Result := 'Forty eight' ;
          '49' : Result := 'Forty nine' ;
          '50' : Result := 'Fifty' ;
          '51' : Result := 'Fifty one' ;
          '52' : Result := 'Fifty two' ;
          '53' : Result := 'Fifty three' ;
          '54' : Result := 'Fifty four' ;
          '55' : Result := 'Fifty five' ;
          '56' : Result := 'Fifty six' ;
          '57' : Result := 'Fifty seven' ;
          '58' : Result := 'Fifty eight' ;
          '59' : Result := 'Fifty nine' ;
     end;
end;


procedure TClockForm.FormCreate(Sender: TObject);
begin
     Color:=clSilver;     //make the windows transparent here
     SetWindowLongPtr(Self.Handle, GWL_EXSTYLE,GetWindowLongPtr(Self.Handle, GWL_EXSTYLE) or WS_EX_LAYERED);
     SetLayeredWindowAttributes(Self.Handle, clSilver, 0, LWA_COLORKEY);

     clkDay.Caption  := 'Text Clock';
     clkDate.Caption := 'Initialising';
     clkTime.Caption := getTimeString(formatdatetime('hh',Now))   + ' : ' + getTimeString(formatdatetime('nn',Now));
end;


procedure TClockForm.MenuItem1Click(Sender: TObject);  // stay on top
begin
     if MenuItem1.Checked = False then
     begin
        MenuItem1.Checked := True;
        FormStyle:=fsSystemStayOnTop
        end
     else begin
        MenuItem1.Checked := False;
        FormStyle := fsStayOnTop;
     end ;
end;


procedure TClockForm.MenuItem2Click(Sender: TObject);   //about
begin
     showMessage('Simple Text Clock v1.0a'+ sLineBreak  + 'Alan Westlake')  ;
end;


procedure TClockForm.MenuItem3Click(Sender: TObject);   //end prog
begin
  Application.Terminate;
end;


procedure TClockForm.MenuItem5Click(Sender: TObject);   //left pos
begin
        Position := poDefaultPosOnly;
        Left:=1;
        Top :=0;
        MenuItem5.Checked:= True;
        MenuItem6.Checked:= False;
        MenuItem7.Checked:= False;
end;


procedure TClockForm.MenuItem6Click(Sender: TObject);   //right pos
begin
        Position := poDefaultPosOnly;
        Left:=  Screen.Width - width;    //screenwidth - form width
        Top :=0;
        MenuItem5.Checked:= False;
        MenuItem6.Checked:= True;
        MenuItem7.Checked:= False;
end;


procedure TClockForm.MenuItem7Click(Sender: TObject);   //centre
begin
      Position := poDesktopCenter;
      MenuItem7.Checked:= True;
      MenuItem6.Checked:= False;
      MenuItem5.Checked:= False;
end;


procedure TClockForm.Timer1Timer(Sender: TObject);
begin
     //clkDay.Caption := formatdatetime('dd-mm-yyyy hh:nn:ss:zzz',Time);
     Time := Now;
     timeString := getTimeString(formatdatetime('hh',Time));
     timeString := timeString + ' : ' + getTimeString(formatdatetime('nn',Time));
     clkTime.Caption := timeString;

     clkDay.Caption := LongDayNames[DayOfWeek(Time)];
     clkDate.Caption :=  formatdatetime('d mmmm yyyy',Time);
end;


procedure TClockForm.initTimerTimer(Sender: TObject);
begin
     if WindowState = wsNormal then begin
       Show;
       ShowWindow(WM_SYSCOMMAND, SW_HIDE);
       Application.Showmainform := false;
       ShowWindow(Application.Handle, SW_HIDE);
       TrayIcon1.visible:=true;
     end;
     initTimer.Enabled:=False;                  //don't need timer anymore
end;
end.

