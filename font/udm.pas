unit uDm;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, ZConnection, ZDataset, Dialogs;

type

  { TfDm }

  TfDm = class(TDataModule)
    ZConnection: TZConnection;
    qryTeste: TZQuery;
  private

  public
    procedure TestarConsulta;

  end;

var
  fDm: TfDm;

implementation

{$R *.lfm}

{ TfDm }

procedure TfDm.TestarConsulta;
begin
  qryTeste.Close;
  qryTeste.Open;

  ShowMessage(
    'Consulta executada com sucesso!' + LineEnding + 'Categorias encontradas: ' +
    IntToStr(qryTeste.RecordCount)
    );

  qryTeste.Close;
end;

end.
