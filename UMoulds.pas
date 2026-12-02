unit UMoulds;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, AdvObj, BaseGrid, AdvGrid,
  DBAdvGrid, Vcl.ExtCtrls, Vcl.ComCtrls, RzTreeVw,Udm, Vcl.StdCtrls, Vcl.Mask,Data.Win.ADODB,
  RzEdit, RzCmboBx, RzLabel;

type
  TFormMoulds = class(TForm)
    RzTreeView1: TRzTreeView;
    Panel1: TPanel;
    Label1: TLabel;
    cbb_ylfs: TRzComboBox;
    Label2: TLabel;
    edt_no: TRzEdit;
    StrGrid1: TAdvStringGrid;
    btn_new: TButton;
    Btn_del: TButton;
    Btn_save: TButton;
    btn_select: TButton;
    RzLabel1: TRzLabel;
    edt_Yldw: TRzEdit;
    StrGrid2: TAdvStringGrid;
    StrGrid3: TAdvStringGrid;
    edt_id: TEdit;
    procedure FormShow(Sender: TObject);
    procedure RzTreeView1Click(Sender: TObject);
    procedure btn_newClick(Sender: TObject);
    procedure Btn_saveClick(Sender: TObject);
    procedure cbb_ylfsChange(Sender: TObject);
    procedure btn_selectClick(Sender: TObject);
    procedure StrGrid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure Btn_delClick(Sender: TObject);

  private
    { Private declarations }
    procedure MouldsTree();
    procedure ClearControl();
  public
    { Public declarations }
    SelectNo:string;
  end;

var
  FormMoulds: TFormMoulds;

implementation
uses
  UComm,UMain;
{$R *.dfm}

procedure TFormMoulds.StrGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
  if gRight = 1 then
  begin
    if (ACol = 1) then CanEdit := True else CanEdit := False;
  end;
end;

procedure TFormMoulds.Btn_delClick(Sender: TObject);
begin
  if RzTreeView1.Selected.Level < 2 then Exit;
  if MessageBox(0,PWideChar('确定要删除编号为'+RzTreeView1.Selected.Text+'的模具吗？'),'提示',MB_yesNO) = ID_YES then
  begin
    ExecSql(Dtm1.qry_moulds,'delete from moulds where mouldsNo='''+RzTreeView1.Selected.Text+'''');
    MouldsTree;
    ClearControl;
  end;
end;

procedure TFormMoulds.btn_newClick(Sender: TObject);
begin
  if btn_new.Caption = '新建模具' then
  begin
    cbb_ylfs.ItemIndex := -1;
    edt_no.Text := '';
    edt_no.Enabled := True;
    //cbb_ylfs.Enabled := True;
    cbb_ylfs.ItemIndex := -1;
    edt_Yldw.Enabled := true;
    cbb_ylfs.Enabled := True;
    RzTreeView1.Enabled := False;

    InitTechniqueCard(StrGrid1,StrGrid2,StrGrid3,Dtm1.qry_moulds);
    btn_new.Caption := '取消';
  end
  else
  begin
    btn_new.Caption := '新建模具';
    edt_no.Enabled := False;
    cbb_ylfs.Enabled := False;
    edt_Yldw.Enabled := False;
    RzTreeView1.Enabled := True;
    ClearControl;
  end;
  
end;

procedure TFormMoulds.Btn_saveClick(Sender: TObject);
var
  i,id:Integer;
  SqlStr:string;
begin
  if cbb_ylfs.Text = '' then
  begin
    ShowMessage('压力方式不能为空');
    cbb_ylfs.SetFocus;
    Exit;
  end;
  if edt_no.Text = '' then
  begin
    ShowMessage('模具编号不能为空');
    edt_no.SetFocus;
    Exit;
  end;
  if edt_Yldw.Text = '' then
  begin
    ShowMessage('压力单位不能为空');
    edt_Yldw.SetFocus;
    Exit;
  end;
  //如果不填，默认为0
  for I := 1 to StrGrid1.RowCount -1 do
  begin
    if StrGrid1.Cells[1,i] = '' then
      StrGrid1.Cells[1,i] := '0';
    if StrGrid1.Cells[2,i] = '' then
      StrGrid1.Cells[2,i] := '0';
  end;
  for I := 1 to StrGrid2.RowCount -1 do
  begin
    if StrGrid2.Cells[2,i] = '' then
      StrGrid2.Cells[2,i] := '0';
  end;
  for I := 1 to StrGrid3.RowCount -1 do
  begin
    if StrGrid3.Cells[2,i] = '' then
      StrGrid3.Cells[2,i] := '0';
  end;
  if edt_no.Enabled then   //新建
  begin
    try
      OpenSql(Dtm1.qry_moulds,'select * from Card where CardNo='''+edt_no.Text+'''');
      if dtm1.qry_moulds.RecordCount > 0 then
      begin
        ShowMessage('模具编号重复，请修改后重试');
        Exit;
      end;

      //保存Card
      SqlStr := 'insert into Card(CardNo,PressureSet,YLDW,AddDate) ';
      SqlStr := SqlStr + 'values('''+ edt_no.Text +''','''+cbb_ylfs.Text+''','''+edt_Yldw.Text+''',''';
      SqlStr := SqlStr + FormatDateTime('yyyy-mm-dd hh:mm:ss',now) + ''')';
      ExecSql(Dtm1.qry_moulds,SqlStr);
      OpenSql(dtm1.qry_moulds,'select id from Card where CardNo='''+edt_no.Text+'''');
      if dtm1.qry_moulds.RecordCount > 0 then
      begin
        id := dtm1.qry_moulds.FieldByName('id').AsInteger;
        edt_id.Text := IntToStr(id);
      end
      else
      begin
        ShowMessage('获取不到卡片ID');
        exit;
      end;
      Dtm1.ADOConnection1.BeginTrans;
      //保存Card1
      for I := 1 to StrGrid1.RowCount -1 do
      begin
        SqlStr := 'insert into Card_1(id,Stage,Rate,Pressure_Diff,Memo)';
        SqlStr := SqlStr + 'values('+inttostr(id)+','''+StrGrid1.Cells[0,i]+''',''';
        SqlStr := SqlStr + StrGrid1.Cells[1,i] + ''',''' + StrGrid1.Cells[2,i]+''',''';
        SqlStr := SqlStr + StrGrid1.Cells[3,i] + ''')';
        ExecSql(Dtm1.qry_moulds,SqlStr);
      end;
      //保存Card2
      for I := 1 to StrGrid2.RowCount -1 do
      begin
        SqlStr := 'insert into Card_2(id,ParamNo,name,param,memo)';
        SqlStr := SqlStr + 'values('+inttostr(id)+','''+strGrid2.Cells[0,i]+''',''';
        SqlStr := SqlStr + StrGrid2.Cells[1,i] + ''',''' + StrGrid2.Cells[2,i] + ''',''';
        SqlStr := SqlStr + StrGrid2.Cells[3,i] + ''')';
        ExecSql(Dtm1.qry_moulds,SqlStr);
      end;
      //保存Card3
      for I := 1 to StrGrid3.RowCount -1 do
      begin
        SqlStr := 'insert into Card_3(id,ControlParm,name,param,memo)';
        SqlStr := SqlStr + 'values('+inttostr(id)+','''+strGrid3.Cells[0,i]+''',''';
        SqlStr := SqlStr + StrGrid3.Cells[1,i] + ''',''' + StrGrid3.Cells[2,i] + ''',''';
        SqlStr := SqlStr + StrGrid3.Cells[3,i] + ''')';
        ExecSql(Dtm1.qry_moulds,SqlStr);
      end;
      dtm1.ADOConnection1.CommitTrans;
      ShowMessage('保存成功');
      edt_no.Enabled := False;
      cbb_ylfs.Enabled := False;
      edt_Yldw.Enabled := False;
      RzTreeView1.Enabled := True;
      StrGrid1.Options := StrGrid1.Options - [goEditing];
    except
      on E:Exception do
      begin
        Dtm1.ADOConnection1.RollbackTrans;          // 事务回滚
        ShowMessage(E.Message);
      end;
    end;
    
  end
  else
  begin
    try
      Dtm1.ADOConnection1.BeginTrans;
      //更新Card1
      for I := 1 to StrGrid1.RowCount -1 do
      begin
        SqlStr := 'update Card_1 set Rate='+StrGrid1.Cells[1,i]+',Pressure_Diff=';
        SqlStr := SqlStr + StrGrid1.Cells[2,i] + ',memo='''+ StrGrid1.Cells[3,i] ;
        SqlStr := SqlStr + ''' where Stage='''+StrGrid1.Cells[0,i]+''' and id='+edt_id.Text;
        ExecSql(dtm1.qry_moulds,SqlStr);
      end;
      //更新Card2
      for i := 1 to StrGrid2.RowCount -1 do
      begin
        SqlStr := 'update card_2 set param=' + StrGrid2.Cells[2,i] + ',memo='''+strgrid2.Cells[3,i];
        SqlStr := SqlStr + ''' where id=' + edt_id.Text + ' and ParamNo='''+strgrid2.Cells[0,i]+'''';
        ExecSql(dtm1.qry_moulds,SqlStr);
      end;
      //更新Card3
      for i := 1 to StrGrid3.RowCount -1 do
      begin
        SqlStr := 'update card_3 set param=' + StrGrid3.Cells[2,i] + ',memo='''+strgrid3.Cells[3,i];
        SqlStr := SqlStr + ''' where id=' + edt_id.Text + ' and ControlParm='''+strgrid3.Cells[0,i]+'''';
        ExecSql(dtm1.qry_moulds,SqlStr);
      end;
      Dtm1.ADOConnection1.CommitTrans;
      ShowMessage('保存成功');
    except
      on E:Exception do
      begin
        Dtm1.ADOConnection1.RollbackTrans;          // 事务回滚
        ShowMessage(E.Message);
      end;
    end;

  end;
end;

procedure TFormMoulds.btn_selectClick(Sender: TObject);
begin
  if (edt_id.Text <> '') then
  begin
    SelectNo := edt_id.Text;
    Close;
  end
  else
  begin
    ShowMessage('未选择模具');
  end;

end;

procedure TFormMoulds.cbb_ylfsChange(Sender: TObject);
var
  ylfs:string;
  i:Integer;
begin
  {ylfs := cbb_ylfs.Text;
  OpenSql(Dtm1.qry_moulds,'select * from templet where PressureSet='''+ylfs+'''');
  FillGrid(StrGrid1,Dtm1.qry_moulds);     }
end;

procedure TFormMoulds.ClearControl;
begin
  edt_no.Text := '';
  cbb_ylfs.ItemIndex := -1;
  InitTechniqueCard(StrGrid1,StrGrid2,StrGrid3,dtm1.qry_moulds);
end;

procedure TFormMoulds.FormShow(Sender: TObject);
begin
  MouldsTree;
  InitTechniqueCard(StrGrid1,StrGrid2,StrGrid3,Dtm1.qry_moulds);
  StrGrid1.VAlignment := vtaCenter;
  SelectNo := '';
  case gRight of
    0:begin
        btn_new.Visible := True;
        Btn_del.Visible := True;
        Btn_save.Visible := True;
        StrGrid1.Options := StrGrid1.Options + [goEditing];
      end;
    1:begin
        Btn_save.Visible := True;
      end;
  end;

end;

procedure TFormMoulds.MouldsTree;
var
  i:Integer;
  TreeNode:TTreeNodes;
  Node,Node1:TTreeNode;
begin
  RzTreeView1.Items.Clear;
  TreeNode := RzTreeView1.Items;
  TreeNode.BeginUpdate;
  Node := TreeNode.AddFirst(nil,'模具列表');
  {低压}
  //if FormMain.RzPageControl1.ActivePageIndex = 2 then
  begin
    Node1 := TreeNode.AddChildFirst(Node,'低压铸造');
    OpenSql(Dtm1.qry_moulds,'select distinct PressureSet,CardNO from Card where PressureSet=''低压铸造''');
    for i := 0 to Dtm1.qry_moulds.RecordCount -1 do
    begin
      TreeNode.AddChildObject(Node1,Dtm1.qry_moulds.fieldbyname('CardNO').asstring,nil);
      Dtm1.qry_moulds.Next;
    end;
  end;
  //else if FormMain.RzPageControl1.ActivePageIndex = 3 then
  begin
    {调压}
    Node1 := TreeNode.AddChild(Node,'调压铸造');
    OpenSql(Dtm1.qry_moulds,'select distinct PressureSet,CardNO from Card where PressureSet=''调压铸造''');
    for i := 0 to Dtm1.qry_moulds.RecordCount -1 do
    begin
      TreeNode.AddChildObject(Node1,Dtm1.qry_moulds.fieldbyname('CardNO').asstring,nil);
      Dtm1.qry_moulds.Next;
    end;
  end;
  //else if FormMain.RzPageControl1.ActivePageIndex = 4 then
  begin
    {差压}
    Node1 := TreeNode.AddChild(Node,'差压铸造');
    OpenSql(Dtm1.qry_moulds,'select distinct PressureSet,CardNO from Card where PressureSet=''差压铸造''');
    for i := 0 to Dtm1.qry_moulds.RecordCount -1 do
    begin
      TreeNode.AddChildObject(Node1,Dtm1.qry_moulds.fieldbyname('CardNO').asstring,nil);
      Dtm1.qry_moulds.Next;
    end;
  end;
  RzTreeView1.FullExpand;
  TreeNode.EndUpdate;
end;

procedure TFormMoulds.RzTreeView1Click(Sender: TObject);
var
  Node:TTreeNode;
  value,parent:string;
  i:Integer;
begin
  if RzTreeView1.Selected.Level < 2 then Exit;

  Node := RzTreeView1.Selected;
  value := Node.Text;
  parent := Node.Parent.Text;
  OpenSql(Dtm1.qry_moulds,'select * from Card where PressureSet='''+parent+''' and CardNo = '''+value+'''');
  cbb_ylfs.ItemIndex := cbb_ylfs.IndexOf(Dtm1.qry_moulds.FieldByName('PressureSet').AsString);
  edt_no.Text := Dtm1.qry_moulds.FieldByName('CardNo').AsString;
  edt_Yldw.Text := dtm1.qry_moulds.FieldByName('Yldw').AsString;
  edt_id.Text := dtm1.qry_moulds.FieldByName('id').AsString;
  InitTechniqueCard(strGrid1,StrGrid2,StrGrid3,Dtm1.qry_moulds);
  FillTechniqueCard(StrGrid1,StrGrid2,StrGrid3,Dtm1.qry_moulds,edt_id.Text);
end;

end.
