
unit uCategoriaCont;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, ZDataset;

type
  TCategoriaController = class
  private
    FQuery: TZQuery;

  public
    constructor Create;
    destructor Destroy; override;

    procedure CarregarCategorias(const id, descricao, ativo: string);
    procedure IncluirCategoria(const ADescricao: string);
    procedure AtualizarCategoria(const AId: integer; const ADescricao: string);
    procedure ExcluirCategoria(const AId: integer);

    property Query: TZQuery read FQuery;
  end;

implementation

uses
  uDM;

constructor TCategoriaController.Create;
begin
  inherited Create;

  FQuery := TZQuery.Create(nil);
  FQuery.Connection := DM.ZConnection;
end;

destructor TCategoriaController.Destroy;
begin
  FQuery.Free;
  inherited Destroy;
end;

procedure TCategoriaController.CarregarCategorias(const id, descricao, ativo: string);
var
  sql: string;
begin
  sql := 'SELECT ID_CATEGORIA, DESCRICAO, ATIVO ' +
         'FROM CATEGORIAS ' +
         'WHERE (:ID = '''' OR ID_CATEGORIA = :ID) ' +
         'AND (:DESCRICAO = '''' OR DESCRICAO CONTAINING :DESCRICAO) ' +
         'AND ATIVO = :ATIVO ' +
         'ORDER BY DESCRICAO';

  FQuery.Close;
  FQuery.SQL.Clear;
  FQuery.SQL.Add(sql);

  FQuery.ParamByName('ID').AsString := id;
  FQuery.ParamByName('DESCRICAO').AsString := descricao;

  if ativo = '' then
    FQuery.ParamByName('ATIVO').AsBoolean := True
  else
    FQuery.ParamByName('ATIVO').AsBoolean := False;

  FQuery.Open;
end;

procedure TCategoriaController.IncluirCategoria(const ADescricao: string);
begin
  FQuery.Close;
  FQuery.SQL.Clear;

  FQuery.SQL.Add(
    'INSERT INTO CATEGORIAS (DESCRICAO) ' + 'VALUES (:DESCRICAO)'
    );

  FQuery.ParamByName('DESCRICAO').AsString :=
    ADescricao;

  FQuery.ExecSQL;

  CarregarCategorias;
end;

procedure TCategoriaController.AtualizarCategoria(const AId: integer;
  const ADescricao: string);
begin
  FQuery.Close;
  FQuery.SQL.Clear;

  FQuery.SQL.Add(
    'UPDATE CATEGORIAS ' + 'SET DESCRICAO = :DESCRICAO ' + 'WHERE ID_CATEGORIA = :ID'
    );

  FQuery.ParamByName('DESCRICAO').AsString :=
    ADescricao;

  FQuery.ParamByName('ID').AsInteger := AId;

  FQuery.ExecSQL;

  CarregarCategorias;
end;

procedure TCategoriaController.ExcluirCategoria(const AId: integer);
begin
  FQuery.Close;
  FQuery.SQL.Clear;

  FQuery.SQL.Add(
    'DELETE FROM CATEGORIAS ' + 'WHERE ID_CATEGORIA = :ID'
    );

  FQuery.ParamByName('ID').AsInteger := AId;

  FQuery.ExecSQL;

  CarregarCategorias;
end;

end.
