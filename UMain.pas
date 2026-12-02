unit UMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RzButton, Vcl.ExtCtrls, RzPanel,
  AdvToolBtn, Vcl.StdCtrls, AdvGlassButton, RzTabs, Vcl.Imaging.pngimage,
  VclTee.TeeGDIPlus, VclTee.TeeComma, VclTee.TeEngine, VclTee.TeeProcs,
  VclTee.Chart, Vcl.Mask, RzEdit, Vcl.Grids, AdvObj, BaseGrid, AdvGrid,
  VclTee.Series, VclTee.TeeURL, VclTee.TeeSeriesTextEd, VclTee.TeeExport,
  VclTee.TeeStore,
  DBAdvGrid, Vcl.DBGrids, RzDBGrid, RzLabel, RzRadChk, VclTee.DBChart,
  Vcl.Buttons, VclTee.TeeExcelSource, VclTee.TeeXML, snap7, RzCmboBx, UComm,
  Vcl.Imaging.jpeg, iComponent, iVCLComponent, iCustomComponent, iPlotComponent,
  iPlot, iLed, iLedRectangle, Data.DB;

type
  TFormMain = class(TForm)
    RzPanel3: TRzPanel;
    Panel9: TPanel;
    Panel7: TPanel;
    Panel6: TPanel;
    Panel5: TPanel;
    Panel4: TPanel;
    Panel3: TPanel;
    Panel2: TPanel;
    Panel1: TPanel;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    Image1: TImage;
    RzPageControl1: TRzPageControl;
    TabSheet1: TRzTabSheet;
    TabSheet2: TRzTabSheet;
    RzGroupBox1: TRzGroupBox;
    RzGroupBox2: TRzGroupBox;
    RzGroupBox3: TRzGroupBox;
    Image2: TImage;
    RzEdit1: TRzEdit;
    RzEdit2: TRzEdit;
    RzEdit3: TRzEdit;
    RzEdit4: TRzEdit;
    GroupBox1: TGroupBox;
    RzEdit5: TRzEdit;
    Label5: TLabel;
    Label6: TLabel;
    RzEdit6: TRzEdit;
    Label7: TLabel;
    Label8: TLabel;
    RzEdit7: TRzEdit;
    Label9: TLabel;
    Label10: TLabel;
    RzEdit8: TRzEdit;
    Label11: TLabel;
    Label12: TLabel;
    RzEdit9: TRzEdit;
    Label13: TLabel;
    Label14: TLabel;
    TabSheet3: TRzTabSheet;
    Image4: TImage;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Panel8: TPanel;
    TabSheet4: TRzTabSheet;
    TabSheet5: TRzTabSheet;
    TabSheet6: TRzTabSheet;
    TabSheet7: TRzTabSheet;
    TabSheet8: TRzTabSheet;
    RzPanel8: TRzPanel;
    GroupBox2: TGroupBox;
    btn_add: TButton;
    btn_del: TButton;
    btn_save: TButton;
    RzDBGrid1: TRzDBGrid;
    Text1: TStaticText;
    Text2: TStaticText;
    Text3: TStaticText;
    Text4: TStaticText;
    GroupBox_Sbjk_ms: TGroupBox;
    SpeedButton1: TSpeedButton;
    Button4: TButton;
    Timer1: TTimer;
    Panel_sbjk_ms: TPanel;
    Button5: TButton;
    Button6: TButton;
    RzLabel2: TRzLabel;
    edt_no: TRzEdit;
    edt_id: TEdit;
    Label1: TLabel;
    cbb_ylfs: TRzComboBox;
    Label2: TLabel;
    edt_Yldw: TRzEdit;
    StrGrid1: TAdvStringGrid;
    StrGrid2: TAdvStringGrid;
    StrGrid3: TAdvStringGrid;
    Button7: TButton;
    iPlot1: TiPlot;
    iLR_DBX110_0: TiLedRectangle;
    iLR_DBX110_1: TiLedRectangle;
    iLR_DBX110_2: TiLedRectangle;
    Label3: TLabel;
    Label4: TLabel;
    Label15: TLabel;
    iLR_DBX110_4: TiLedRectangle;
    iLR_DBX110_5: TiLedRectangle;
    iLR_DBX110_6: TiLedRectangle;
    iLR_DBX110_7: TiLedRectangle;
    iLR_DBX111_0: TiLedRectangle;
    iLR_DBX111_1: TiLedRectangle;
    iLR_DBX111_2: TiLedRectangle;
    iLR_DBX111_3: TiLedRectangle;
    iLR_DBX111_4: TiLedRectangle;
    iLR_DBX111_5: TiLedRectangle;
    iLR_DBX111_6: TiLedRectangle;
    iLR_DBX111_7: TiLedRectangle;
    iLR_DBX112_0: TiLedRectangle;
    iLR_DBX112_1: TiLedRectangle;
    iLR_DBX112_2: TiLedRectangle;
    iLR_DBX112_3: TiLedRectangle;
    iPlot2: TiPlot;
    Panel10: TPanel;
    GroupBox3: TGroupBox;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Button8: TButton;
    Button9: TButton;
    Button10: TButton;
    Button11: TButton;
    RzLabel1: TRzLabel;
    RzLabel3: TRzLabel;
    RzLabel4: TRzLabel;
    RzLabel5: TRzLabel;
    RzLabel6: TRzLabel;
    RzLabel7: TRzLabel;
    Edit5: TEdit;
    Edit6: TEdit;
    RzLabel8: TRzLabel;
    Edit7: TEdit;
    RzLabel9: TRzLabel;
    Edit8: TEdit;
    RzLabel10: TRzLabel;
    RzLabel11: TRzLabel;
    RzLabel12: TRzLabel;
    RzLabel13: TRzLabel;
    RzEdit11: TRzEdit;
    RzEdit12: TRzEdit;
    RzEdit13: TRzEdit;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    StaticText6: TStaticText;
    StaticText7: TStaticText;
    StaticText8: TStaticText;
    StaticText9: TStaticText;
    StaticText10: TStaticText;
    StaticText11: TStaticText;
    StaticText12: TStaticText;
    StaticText13: TStaticText;
    StaticText14: TStaticText;
    StaticText15: TStaticText;
    StaticText16: TStaticText;
    Grid_RealTime: TAdvStringGrid;
    procedure Panel9Click(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
    procedure Panel2Click(Sender: TObject);
    procedure Panel3Click(Sender: TObject);
    procedure Panel4Click(Sender: TObject);
    procedure Panel5Click(Sender: TObject);
    procedure Panel6Click(Sender: TObject);
    procedure Panel7Click(Sender: TObject);
    procedure GroupBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Panel8Click(Sender: TObject);
    procedure btn_addClick(Sender: TObject);
    procedure btn_delClick(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);
    procedure EditMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure LabelMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Text1DblClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Panel_sbjk_msMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
    procedure CursorControl(Control: TControl; Shift: TShiftState;
      X, Y, Prec: Integer);
    procedure ManipulateControl(Control: TControl; Shift: TShiftState;
      X, Y, Prec: Integer);
    procedure MoveControl(Sender: TObject; ControlType: string);

    procedure ChangeButtonColor(num: Integer);
    procedure SaveControlInfo();
    procedure LoadControlInfo();
    function GetCtrlName(Sender: TObject): string;
    function GetCtrlLeft(Sender: TObject): Integer;
    function GetCtrlTop(Sender: TObject): Integer;
    function DownLoadParam(iType: Integer): Boolean;
    function ReadPlcData(): Boolean;
    procedure snapscreen(a, b, c, d: Integer; filename: string);
  public
    { Public declarations }

  end;

var
  FormMain: TFormMain;
  mouldsNo: string;
  number: Integer;
  ListDY: TStringList;
  ListGY: TStringList;
  ListCY: TStringList;
  ListPLC: TStringList;
  PlcData: Tplcrec;
  Client: TS7Client;

implementation

uses
  Udm, UMoulds, System.IniFiles;
{$R *.dfm}

procedure TFormMain.Button1Click(Sender: TObject);
begin
  FormMoulds.ShowModal;
  if FormMoulds.SelectNo <> '' then
  begin
    OpenSql(Dtm1.qry_moulds, 'select * from card where id=' +
      FormMoulds.SelectNo);
    edt_no.Text := Dtm1.qry_moulds.FieldByName('CardNo').AsString;
    edt_Yldw.Text := Dtm1.qry_moulds.FieldByName('yldw').AsString;
    edt_id.Text := Dtm1.qry_moulds.FieldByName('id').AsString;
    cbb_ylfs.ItemIndex := cbb_ylfs.IndexOf
      (Dtm1.qry_moulds.FieldByName('PressureSet').AsString);
    if (Dtm1.qry_moulds.FieldByName('PressureSet')).AsString = '低压铸造' then
      image4.Picture.LoadFromFile(gPath + 'PIC\1.jpg')
    else
      Image4.Picture.LoadFromFile(gPath + 'PIC\1a.jpg');
    // FillGrid(StrGrid_Dy,Dtm1.qry_moulds);
    mouldsNo := FormMoulds.SelectNo;
    FillTechniqueCard(StrGrid1, StrGrid2, StrGrid3, Dtm1.qry_moulds,
      FormMoulds.SelectNo);
    FillTechniqueCard(Grid_RealTime,nil,nil,Dtm1.qry_moulds,FormMoulds.SelectNo);
  end;
end;

procedure TFormMain.Button5Click(Sender: TObject);
begin
  Timer1.Enabled := not Timer1.Enabled;
end;

procedure TFormMain.btn_addClick(Sender: TObject);
begin
  Dtm1.qry_user.Append;
end;

procedure TFormMain.btn_delClick(Sender: TObject);
begin
  if Dtm1.qry_user.Eof then
    Exit;

  if MessageBox(0, '确认删除此用户？', '提示', mb_yesno) = ID_YES then
  begin
    Dtm1.qry_user.Delete;
  end;
end;

procedure TFormMain.btn_saveClick(Sender: TObject);
var
  i: Integer;
begin
  for i := 0 to Dtm1.qry_user.RecordCount do
  begin
    if (Dtm1.qry_user.FieldByName('UserName').AsString = '') or
      (Dtm1.qry_user.FieldByName('PassWord').AsString = '') or
      (Dtm1.qry_user.FieldByName('UserRight').AsString = '') then
    begin
      ShowMessage('用户名、密码或用户权限不能为空');
      Exit;
    end;
  end;
  try
    Dtm1.qry_user.UpdateBatch();
    ShowMessage('保存成功');
  except
    on Ex: Exception do
      ShowMessage('保存失败:' + Ex.Message);
  end;

end;

procedure TFormMain.Button7Click(Sender: TObject);
begin
  snapscreen(TabSheet3.Left,TabSheet3.Top+25,Image4.Width,Image4.Top+40,'c:\21.jpg');
  ShowMessage(IntToStr(FormMain.Height)+','+inttostr(FormMain.Width));
end;

procedure TFormMain.ChangeButtonColor(num: Integer);
var
  i: Integer;
begin
  for i := 1 to 8 do
  begin
    if i <> num then
      TPanel(FindComponent('panel' + inttostr(i))).Color := $F0FBFF;
  end;
  RzPageControl1.ActivePageIndex := num - 1;
end;

procedure TFormMain.EditMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Shift = [ssCtrl, ssLeft] then
  begin
    MoveControl(Sender, 'TRzEdit')
  end;
end;

procedure TFormMain.CursorControl(Control: TControl; Shift: TShiftState;
  X, Y, Prec: Integer);
begin
  // 光标在控件的最左侧
  if (X <= Prec) and (Y > Prec) and (Y < Control.Height - Prec) then
    Control.Cursor := crSizeWE
    // 光标在控件的最右侧
  else if (X >= Control.Width - Prec) and (Y > Prec) and
    (Y < Control.Height - Prec) then
    Control.Cursor := crSizeWE
    // 光标在控件的最上侧
  else if (X > Prec) and (X < Control.Width - Prec) and (Y <= Prec) then
    Control.Cursor := crSizeNS
    // 光标在控件的左上角
  else if (X <= Prec) and (Y <= Prec) then
    Control.Cursor := crSizeNWSE
    // 光标在控件的右上角
  else if (X >= Control.Width - Prec) and (Y <= Prec) then
    Control.Cursor := crSizeNESW
    // 光标在控件的最下侧
  else if (X > Prec) and (X < Control.Width - Prec) and
    (Y >= Control.Height - Prec) then
    Control.Cursor := crSizeNS
    // 光标在控件的左下角
  else if (X <= Prec) and (Y >= Control.Height - Prec) then
    Control.Cursor := crSizeNESW
    // 光标在控件的右下角
  else if (X >= Control.Width - Prec) and (Y >= Control.Height - Prec) then
    Control.Cursor := crSizeNWSE
    // 光标在控件的客户区(移动整个控件)
  else if (X > 5) and (Y > 5) and (X < Control.Width - 5) and
    (Y < Control.Height - 5) then
    Control.Cursor := crSizeAll
  else
    Control.Cursor := crDefault; // 恢复默认光标
end;

function TFormMain.DownLoadParam(iType: Integer): Boolean;
var
  buf: array [0 .. 217] of Byte;
  i: Integer;
  grid: TAdvStringGrid;
  offset: Integer;
  sBin: string;
begin
  FillChar(buf, 218, 0);
  sBin := '1'; // 启动加工
  sBin := sBin + '1'; // 压差建立模式选择
  sBin := sBin + '000000'; // 备用
  buf[0] := binToDec(sBin);
  buf[1] := 0;
  S7.ValWord[@buf[2]] := cbb_ylfs.ItemIndex; // 操作模式
  S7.ValWord[@buf[4]] := StrToInt(edt_id.Text); // 图纸号
  S7.ValReal[@buf[40]] := StrToFloat(StrGrid1.Cells[1, 1]); // 第1段升压速率
  S7.ValReal[@buf[44]] := StrToFloat(StrGrid1.Cells[2, 1]); // 第1段压差
  S7.ValReal[@buf[48]] := StrToFloat(StrGrid1.Cells[1, 2]); // 第2段升压速率
  S7.ValReal[@buf[52]] := StrToFloat(StrGrid1.Cells[2, 2]); // 第2段压差
  S7.ValReal[@buf[56]] := StrToFloat(StrGrid1.Cells[1, 3]); // 第3段升压速率
  S7.ValReal[@buf[60]] := StrToFloat(StrGrid1.Cells[2, 3]); // 第3段压差
  S7.ValReal[@buf[64]] := StrToFloat(StrGrid1.Cells[1, 4]); // 第4段升压速率
  S7.ValReal[@buf[68]] := StrToFloat(StrGrid1.Cells[2, 4]); // 第4段压差
  S7.ValReal[@buf[72]] := StrToFloat(StrGrid1.Cells[1, 5]); // 第5段升压速率
  S7.ValReal[@buf[76]] := StrToFloat(StrGrid1.Cells[2, 5]); // 第5段压差
  S7.ValReal[@buf[80]] := StrToFloat(StrGrid1.Cells[1, 6]); // 第6段升压速率
  S7.ValReal[@buf[84]] := StrToFloat(StrGrid1.Cells[2, 6]); // 第6段压差
  S7.ValReal[@buf[88]] := StrToFloat(StrGrid1.Cells[1, 7]); // 第7段升压速率
  S7.ValReal[@buf[92]] := StrToFloat(StrGrid1.Cells[2, 7]); // 第7段压差
  S7.ValReal[@buf[96]] := StrToFloat(StrGrid1.Cells[1, 8]); // 第8段升压速率
  S7.ValReal[@buf[100]] := StrToFloat(StrGrid1.Cells[2, 8]); // 第8段压差
  S7.ValReal[@buf[104]] := StrToFloat(StrGrid1.Cells[1, 9]); // 第9段升压速率
  S7.ValReal[@buf[108]] := StrToFloat(StrGrid1.Cells[2, 9]); // 第9段压差
  S7.ValReal[@buf[112]] := StrToFloat(StrGrid1.Cells[1, 10]); // 第10段升压速率
  S7.ValReal[@buf[116]] := StrToFloat(StrGrid1.Cells[2, 10]); // 第10段压差
  // strgrid2
  S7.ValReal[@buf[120]] := StrToFloat(StrGrid2.Cells[2, 1]); // 压差上限保护
  S7.ValReal[@buf[124]] := StrToFloat(StrGrid2.Cells[2, 2]); // 结壳增压1速率
  S7.ValReal[@buf[128]] := StrToFloat(StrGrid2.Cells[2, 3]); // 结壳增压1
  S7.ValReal[@buf[132]] := StrToFloat(StrGrid2.Cells[2, 4]); // 结壳增压2速率
  S7.ValReal[@buf[136]] := StrToFloat(StrGrid2.Cells[2, 5]); // 结壳增压2
  S7.ValReal[@buf[140]] := StrToFloat(StrGrid2.Cells[2, 6]); // 结晶增压速率
  S7.ValReal[@buf[144]] := StrToFloat(StrGrid2.Cells[2, 7]); // 结晶增压
  S7.ValReal[@buf[148]] := StrToFloat(StrGrid2.Cells[2, 8]); // 结晶保压时间
  S7.ValReal[@buf[152]] := StrToFloat(StrGrid2.Cells[2, 9]); // 压差同步压力
  S7.ValReal[@buf[156]] := StrToFloat(StrGrid2.Cells[2, 10]); // 调压真空压力
  S7.ValReal[@buf[160]] := StrToFloat(StrGrid2.Cells[2, 11]); // 调压同步升压下罐上限
  // strgrid3
  S7.ValReal[@buf[164]] := StrToFloat(StrGrid3.Cells[2, 1]); // 低压控制器比例系数K
  S7.ValReal[@buf[168]] := StrToFloat(StrGrid3.Cells[2, 2]); // 低压控制器积分时间参数I
  S7.ValReal[@buf[172]] := StrToFloat(StrGrid3.Cells[2, 3]); // 低压控制器微分时间参数D
  S7.ValReal[@buf[176]] := StrToFloat(StrGrid3.Cells[2, 4]); // 差压控制器比例系数K
  S7.ValReal[@buf[180]] := StrToFloat(StrGrid3.Cells[2, 5]); // 差压控制器积分时间参数I
  S7.ValReal[@buf[184]] := StrToFloat(StrGrid3.Cells[2, 6]); // 差压控制器微分时间参数D
  S7.ValReal[@buf[188]] := StrToFloat(StrGrid3.Cells[2, 7]); // 差压调节阀初始开度
  S7.ValReal[@buf[192]] := StrToFloat(StrGrid3.Cells[2, 8]); // 调压控制器比例系数K
  S7.ValReal[@buf[196]] := StrToFloat(StrGrid3.Cells[2, 9]); // 调压控制器积分时间参数I
  S7.ValReal[@buf[200]] := StrToFloat(StrGrid3.Cells[2, 10]); // 调压控制器微分时间参数D
  S7.ValReal[@buf[204]] := StrToFloat(StrGrid3.Cells[2, 11]); // 调压同步初始开度

  i := Client.DBWrite(gDbWrite, 0, 218, @buf);
  if i <> 0 then
    ShowMessage(CliErrorText(i));
end;

procedure TFormMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SaveControlInfo;
end;

procedure TFormMain.FormCreate(Sender: TObject);
begin
  init;
end;

procedure TFormMain.FormShow(Sender: TObject);
var
  i: Integer;
  ret: Integer;
begin
  Client := TS7Client.Create;
  ret := Client.ConnectTo(gIP, 0, 2);
  if ret <> 0 then
  begin
    ShowMessage(CliErrorText(ret));
  end;
  LoadControlInfo;
  RzPageControl1.DoubleBuffered := true;

  if gRight = 0 then
  begin
    Panel8.Visible := true;
  end;
  for i := 0 to RzPageControl1.PageCount - 1 do
  begin
    // RzPageControl1.Pages[i].TabVisible := False;//隐藏
    RzPageControl1.Pages[i].DoubleBuffered := true;
  end;
  InitTechniqueCard(StrGrid1, StrGrid2, StrGrid3, Dtm1.qry_moulds);
  InitTechniqueCard(Grid_RealTime, nil, nil, Dtm1.qry_moulds);
  number := 0;

  ListDY := TStringList.Create;
  ListDY.Add('K1=float'); // K1          0
  ListDY.Add('K21=float'); // K21         1
  ListDY.Add('K22=float'); // K22         2
  ListDY.Add('K3=float'); // K3          3
  ListDY.Add('K4=float'); // K4          4
  ListDY.Add('t5_t4=int'); // t5-t4       5
  ListDY.Add('t7_t6=int'); // t7-t6       6
  ListDY.Add('YCSX=float'); // 压差上限    7
  ListDY.Add('P3=float'); // P3          8
  ListDY.Add('P4=float'); // P4          9
  ListDY.Add('XZYCYSZ=float'); // 型中压差预设值  10
  ListDY.Add('QDYS=float'); // 启动延时    10
  ListDY.Add('Kp=float'); // Kp          11
  ListDY.Add('Ti=float'); // Ti          12
  ListDY.Add('Td=float'); // Td          13
  ListDY.Add('QKBC=float'); // 前馈补偿    14
  ListDY.Add('JFZY=int'); // 积分作用    15
  ListDY.Add('WFZY=int'); // 微分作用    16
  ListGY := TStringList.Create;
  ListCY := TStringList.Create;
  ListPLC := TStringList.Create;
  ListPLC.Add('SGYL=float'); // 上罐压力    0
  ListPLC.Add('XGYL=float'); // 下罐压力    1
  ListPLC.Add('YC=float'); // 压差        2
  ListPLC.Add('YCSD=float'); // 压差设定    3
  ListPLC.Add('QYYL=float'); // 气源压力    4
  ListPLC.Add('XDing=float'); // 型顶        5
  ListPLC.Add('XZ=float'); // 型中        6
  ListPLC.Add('XDi=float'); // 型底        7
  ListPLC.Add(''); //
  ListPLC.Add('');
  ListPLC.Add('');
  ListPLC.Add('');
  ListPLC.Add('');
end;

function TFormMain.GetCtrlLeft(Sender: TObject): Integer;
begin
  if Sender is TRzEdit then
    Result := (Sender as TRzEdit).Left
  else if Sender is TStaticText then
    Result := (Sender as TStaticText).Left
  else if Sender is TGroupBox then
    Result := (Sender as TGroupBox).Left;
end;

function TFormMain.GetCtrlName(Sender: TObject): string;
begin
  if Sender is TRzEdit then
    Result := (Sender as TRzEdit).Name
  else if Sender is TStaticText then
    Result := (Sender as TStaticText).Name
  else if Sender is TGroupBox then
    Result := (Sender as TGroupBox).Name;
end;

function TFormMain.GetCtrlTop(Sender: TObject): Integer;
begin
  if Sender is TRzEdit then
    Result := (Sender as TRzEdit).top
  else if Sender is TStaticText then
    Result := (Sender as TStaticText).top
  else if Sender is TGroupBox then
    Result := (Sender as TGroupBox).top;
end;

procedure TFormMain.GroupBox1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Shift = [ssCtrl, ssLeft] then
  begin
    MoveControl(Sender, 'TGroupBox')
  end;
end;

procedure TFormMain.LabelMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Shift = [ssCtrl, ssLeft] then
  begin
    MoveControl(Sender, 'TLabel')
  end;
end;

procedure TFormMain.LoadControlInfo;
var
  i: Integer;
  sqlstr: string;
  obj: TObject;
begin
  sqlstr := 'select * from CtrlInfo';
  OpenSql(Dtm1.qry_moulds, sqlstr);

  for i := 0 to Dtm1.qry_moulds.RecordCount - 1 do
  begin
    obj := FindComponent(Dtm1.qry_moulds.FieldByName('CtrlName').AsString);
    if obj is TRzEdit then
    begin
      (obj as TRzEdit).Left := Dtm1.qry_moulds.FieldByName('x').AsInteger;
      (obj as TRzEdit).top := Dtm1.qry_moulds.FieldByName('y').AsInteger;
    end
    else if obj is TGroupBox then
    begin
      (obj as TGroupBox).Left := Dtm1.qry_moulds.FieldByName('x').AsInteger;
      (obj as TGroupBox).top := Dtm1.qry_moulds.FieldByName('y').AsInteger;
    end
    else if obj is TStaticText then
    begin
      (obj as TStaticText).Left := Dtm1.qry_moulds.FieldByName('x').AsInteger;
      (obj as TStaticText).top := Dtm1.qry_moulds.FieldByName('y').AsInteger;
      (obj as TStaticText).Caption := Dtm1.qry_moulds.FieldByName
        ('text').AsString;
    end;
    Dtm1.qry_moulds.Next;
  end;
end;

procedure TFormMain.ManipulateControl(Control: TControl; Shift: TShiftState;
  X, Y, Prec: Integer);
var
  SC_MANIPULATE: Word; // 保存对应消息值
begin
  // 光标在控件的最左侧
  if (X <= Prec) and (Y > Prec) and (Y < Control.Height - Prec) then
    SC_MANIPULATE := $F001
    // 光标在控件的最右侧
  else if (X >= Control.Width - Prec) and (Y > Prec) and
    (Y < Control.Height - Prec) then
    SC_MANIPULATE := $F002
    // 光标在控件的最上侧
  else if (X > Prec) and (X < Control.Width - Prec) and (Y <= Prec) then
    SC_MANIPULATE := $F003
    // 光标在控件的左上角
  else if (X <= Prec) and (Y <= Prec) then
    SC_MANIPULATE := $F004
    // 光标在控件的右上角
  else if (X >= Control.Width - Prec) and (Y <= Prec) then
    SC_MANIPULATE := $F005
    // 光标在控件的最下侧
  else if (X > Prec) and (X < Control.Width - Prec) and
    (Y >= Control.Height - Prec) then
    SC_MANIPULATE := $F006
    // 光标在控件的左下角
  else if (X <= Prec) and (Y >= Control.Height - Prec) then
    SC_MANIPULATE := $F007
    // 光标在控件的右下角
  else if (X >= Control.Width - Prec) and (Y >= Control.Height - Prec) then
    SC_MANIPULATE := $F008
    // 光标在控件的客户区 ( 移动整个控件 )
  else if (X > 5) and (Y > 5) and (X < Control.Width - 5) and
    (Y < Control.Height - 5) then
    SC_MANIPULATE := $F009
  else
    SC_MANIPULATE := $F000;
  if Shift = [ssLeft] then
  begin
    ReleaseCapture;
    Control.Perform(WM_SYSCOMMAND, SC_MANIPULATE, 0); // 向控件发送改变光标消息
  end;

end;

procedure TFormMain.Panel1Click(Sender: TObject);
begin
  Panel1.Color := $FFFFC1;
  ChangeButtonColor(1);
end;

procedure TFormMain.Panel2Click(Sender: TObject);
begin
  Panel2.Color := $C1FFC1;
  ChangeButtonColor(2);
end;

procedure TFormMain.Panel3Click(Sender: TObject);
begin
  Panel3.Color := $00FFFF;
  ChangeButtonColor(3);
end;

procedure TFormMain.Panel4Click(Sender: TObject);
begin
  Panel4.Color := $81C1FF;
  ChangeButtonColor(4);
end;

procedure TFormMain.Panel5Click(Sender: TObject);
begin
  Panel5.Color := $C1C1FF;
  ChangeButtonColor(5);
end;

procedure TFormMain.Panel6Click(Sender: TObject);
begin
  Panel6.Color := $00C1C1;
  ChangeButtonColor(6);
end;

procedure TFormMain.Panel7Click(Sender: TObject);
begin
  Panel7.Color := $C1C100;
  ChangeButtonColor(7);
  ShowMessage(inttostr(FormMain.Width) + ',' + inttostr(FormMain.Height));
end;

procedure TFormMain.Panel8Click(Sender: TObject);
begin
  Panel8.Color := $C1C1C1;
  ChangeButtonColor(8);
end;

procedure TFormMain.Panel9Click(Sender: TObject);
begin
  Close;
end;

procedure TFormMain.Panel_sbjk_msMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Shift = [ssCtrl, ssLeft] then
  begin
    MoveControl(Sender, 'TPanel')
  end;
end;

function TFormMain.ReadPlcData: Boolean;
VAR
  buf: array [0 .. 116] of Byte;
  i: Integer;
begin
  FillChar(buf, 117, 0);
  i := Client.DBRead(gDbRead, 0, 117, @buf);
  if i <> 0 then
  begin
    ShowMessage(CliErrorText(i));
    Exit;
  end;
  PlcData.DBD0 := S7.ValReal[@buf[0]];
  PlcData.DBD4 := S7.ValReal[@buf[4]];
  PlcData.DBD8 := S7.ValReal[@buf[8]];
  PlcData.DBD12 := S7.ValReal[@buf[12]];
  PlcData.DBD16 := S7.ValReal[@buf[16]];
  PlcData.DBD20 := S7.ValReal[@buf[20]];
  PlcData.DBD24 := S7.ValReal[@buf[24]];
  PlcData.DBD28 := S7.ValReal[@buf[28]];
  PlcData.DBD32 := S7.ValReal[@buf[32]];
  PlcData.DBD36 := S7.ValReal[@buf[36]];

  PlcData.DBw100 := S7.ValWord[@buf[100]];

  // PlcData.DBX110_0 := S7.ValBit[@buf[110],0];
  // S7.ValBit[@buf[0],0];
end;

procedure TFormMain.SaveControlInfo;
var
  ControlList: array [0 .. 9] of TObject;
  i: Integer;
  sqlstr: string;
begin
  // ControlList := (RzEdit1,RzEdit2,RzEdit3,RzEdit4,GroupBox1);
  ControlList[0] := RzEdit1;
  ControlList[1] := RzEdit2;
  ControlList[2] := RzEdit3;
  ControlList[3] := RzEdit4;
  ControlList[4] := GroupBox1;
  ControlList[5] := Text1;
  ControlList[6] := Text2;
  ControlList[7] := Text3;
  ControlList[8] := Text4;
  ControlList[9] := GroupBox_Sbjk_ms;
  for i := 0 to High(ControlList) do
  begin
    sqlstr := 'delete ctrlinfo where ctrlName=''' +
      GetCtrlName(ControlList[i]) + '''';
    ExecSql(Dtm1.qry_moulds, sqlstr);
    sqlstr := 'insert into ctrlinfo values(''' +
      GetCtrlName(ControlList[i]) + ''',';
    sqlstr := sqlstr + inttostr(GetCtrlLeft(ControlList[i])) + ',';
    sqlstr := sqlstr + inttostr(GetCtrlTop(ControlList[i])) + ',''';
    if ControlList[i] is TStaticText then
      sqlstr := sqlstr + (ControlList[i] as TStaticText).Caption + ''')'
    else
      sqlstr := sqlstr + ''')';
    ExecSql(Dtm1.qry_moulds, sqlstr);
  end;
end;

procedure TFormMain.snapscreen(a, b, c, d: Integer; filename: string);
var
  bmpscreen: Tbitmap;
  jpegscreen: Tjpegimage;
  FullscreenCanvas: TCanvas;
  dc: HDC;
  sourceRect, destRect: TRect;
begin
  try
    dc := getdc(0);
    FullscreenCanvas := TCanvas.Create;
    FullscreenCanvas.Handle := dc;
    bmpscreen := Tbitmap.Create;
    bmpscreen.Width := c - a;
    bmpscreen.Height := d - b;
    sourceRect := rect(0, 0, c - a, d - b);
    destRect := rect(a, b, c, d);
    bmpscreen.Canvas.CopyRect(sourceRect, FullscreenCanvas, destRect);
    jpegscreen := Tjpegimage.Create;
    jpegscreen.Assign(bmpscreen);
    jpegscreen.CompressionQuality := 100;
    jpegscreen.SaveToFile(filename);
    FullscreenCanvas.Free;
    bmpscreen.Free;
    jpegscreen.Free;
    ReleaseDC(0, dc);
  except
  end;

end;

procedure TFormMain.SpeedButton1Click(Sender: TObject);
begin
  DownLoadParam(0);
end;

procedure TFormMain.Text1DblClick(Sender: TObject);
begin
  if gRight = 0 then
    (Sender as TStaticText).Caption := InputBox('输入名称', '输入要改变的名称:',
      (Sender as TStaticText).Caption);
end;

procedure TFormMain.MoveControl(Sender: TObject; ControlType: string);
begin
  if gRight <> 0 then
    Exit;

  ReleaseCapture;
  if ControlType = 'TRzEdit' then
  begin
    SendMessage((Sender as TRzEdit).Handle, WM_SYSCOMMAND,
      SC_MOVE + HTCAPTION, 0);
  end
  else if ControlType = 'TGroupBox' then
  begin
    SendMessage((Sender as TGroupBox).Handle, WM_SYSCOMMAND,
      SC_MOVE + HTCAPTION, 0);
  end
  else if ControlType = 'TLabel' then
  begin
    SendMessage((Sender as TStaticText).Handle, WM_SYSCOMMAND,
      SC_MOVE + HTCAPTION, 0);
  end
  else if ControlType = 'TPanel' then
  begin
    SendMessage((Sender as TPanel).Handle, WM_SYSCOMMAND,
      SC_MOVE + HTCAPTION, 0);
  end;
end;

end.
