unit uCategorias;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs;

type

  { TfCategorias }

  TfCategorias = class(TForm)
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
  private

  public

  end;

var
  fCategorias: TfCategorias;

implementation

{$R *.lfm}

{ TfCategorias }

procedure TfCategorias.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  CloseAction := caFree;  // destrói o formulário
  fCategorias := nil;           // limpa a variável
end;

end.
