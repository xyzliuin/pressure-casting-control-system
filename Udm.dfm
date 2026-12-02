object Dtm1: TDtm1
  OldCreateOrder = False
  Height = 554
  Width = 753
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=a1a2a3;Persist Security Info=True;U' +
      'ser ID=sa;Initial Catalog=DevMake;Data Source=.'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 128
    Top = 104
  end
  object qry_moulds: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from moulds')
    Left = 360
    Top = 160
  end
  object ds_moulds: TDataSource
    DataSet = qry_moulds
    Left = 360
    Top = 232
  end
  object qry_user: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select * from users')
    Left = 448
    Top = 176
  end
  object ds_user: TDataSource
    DataSet = qry_user
    Left = 448
    Top = 240
  end
  object qry_Job: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select * from job_data where id='#39'0'#39)
    Left = 528
    Top = 168
  end
  object ds_Job: TDataSource
    Left = 528
    Top = 240
  end
end
