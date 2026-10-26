unit uPrincipal;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, Menus,
  ActnList, ExtCtrls;

type

  { TfPrincipal }

  TfPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastro: TMenuItem;
    Categoria: TMenuItem;
    Panel1: TPanel;
    procedure CategoriaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
  private

  public

  end;

var
  fPrincipal: TfPrincipal;

implementation

uses uCategorias, uDm;

  {$R *.lfm}

  { TfPrincipal }

procedure TfPrincipal.CategoriaClick(Sender: TObject);
begin
  if not Assigned(fCategorias) then
    fCategorias := TfCategorias.Create(Application);

  fCategorias.Show;
end;


procedure TfPrincipal.FormCreate(Sender: TObject);
begin

  Width := 1280;
  Height := 720;
  WindowState := wsMaximized;
end;

procedure TfPrincipal.Panel1Click(Sender: TObject);
begin

end;

end.
