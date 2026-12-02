unit Udm;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  TDtm1 = class(TDataModule)
    ADOConnection1: TADOConnection;
    qry_moulds: TADOQuery;
    ds_moulds: TDataSource;
    qry_user: TADOQuery;
    ds_user: TDataSource;
    qry_Job: TADOQuery;
    ds_Job: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Dtm1: TDtm1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
