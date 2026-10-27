unit uCategoriaCont;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, ZDataset, BufDataset;

type
  TCategoriaController = class
  private
    FQuery: TZQuery;
    FMemCategoria: TBufDataset;

  public
    constructor Create;
    destructor Destroy; override;

    procedure CarregarEmMemoria;

    procedure IncluirCategoria(
      const ADescricao: string
    );

    procedure AtualizarCategoria(
      const AId: Integer;
      const ADescricao: string
    );

    procedure ExcluirCategoria(
      const AId: Integer
    );

    property MemCategoria: TBufDataset
      read FMemCategoria;
  end;

implementation

uses
  uDm;

constructor TCategoriaController.Create;
begin
  inherited Create;

  FQuery := TZQuery.Create(nil);
  FQuery.Connection := Dm.ZConnection;

  FMemCategoria := TBufDataset.Create(nil);
end;

destructor TCategoriaController.Destroy;
begin
  FMemCategoria.Free;
  FQuery.Free;

  inherited Destroy;
end;

procedure TCategoriaController.CarregarEmMemoria;
begin
  FQuery.Close;
  FQuery.SQL.Clear;

  FQuery.SQL.Add(
    'SELECT id_categoria, descricao FROM categoria'
  );

  FQuery.Open;

  FMemCategoria.Close;
  FMemCategoria.CopyFromDataset(FQuery, True);

  FQuery.Close;
end;

procedure TCategoriaController.IncluirCategoria(
  const ADescricao: string
);
begin
  FQuery.Close;
  FQuery.SQL.Clear;

  FQuery.SQL.Add(
    'INSERT INTO categoria (descricao) ' +
    'VALUES (:descricao)'
  );

  FQuery.ParamByName('descricao').AsString :=
    ADescricao;

  FQuery.ExecSQL;

  CarregarEmMemoria;
end;

procedure TCategoriaController.AtualizarCategoria(
  const AId: Integer;
  const ADescricao: string
);
begin
  FQuery.Close;
  FQuery.SQL.Clear;

  FQuery.SQL.Add(
    'UPDATE categoria ' +
    'SET descricao = :descricao ' +
    'WHERE id_categoria = :id'
  );

  FQuery.ParamByName('descricao').AsString :=
    ADescricao;

  FQuery.ParamByName('id').AsInteger := AId;

  FQuery.ExecSQL;

  CarregarEmMemoria;
end;

procedure TCategoriaController.ExcluirCategoria(
  const AId: Integer
);
begin
  FQuery.Close;
  FQuery.SQL.Clear;

  FQuery.SQL.Add(
    'DELETE FROM categoria ' +
    'WHERE id_categoria = :id'
  );

  FQuery.ParamByName('id').AsInteger := AId;

  FQuery.ExecSQL;

  CarregarEmMemoria;
end;

end.

