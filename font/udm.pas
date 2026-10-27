unit uDm;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, ZConnection, ZDataset;

type

  { TDm }

  TDm = class(TDataModule)
    ZConnection: TZConnection;
    qryTeste: TZQuery;
  private

  public
    procedure TestarConsulta;

  end;

var
  Dm: TDm;

implementation

{$R *.lfm}

{ TDm }

procedure TDm.TestarConsulta;
begin

end;

end.
