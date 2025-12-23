unit SimpleInterface;

interface

uses
    System.Classes,
    System.Generics.Collections,
    Data.DB,
    System.TypInfo,
    System.SysUtils,
    System.JSON,
    Datasnap.DBClient;

type
    iSimpleDAOSQLAttribute<T: class> = interface;

    iSimpleDAO<T: class> = interface
        ['{19261B52-6122-4C41-9DDE-D3A1247CC461}']
        function Insert(aValue: T; var pDeuErro: Boolean): iSimpleDAO<T>; overload;
        function Update(aValue: T; const alistFieldsNotRequest: TList<String>): iSimpleDAO<T>; overload;
        function Delete(aValue: T): iSimpleDAO<T>; overload;
        function LastID: iSimpleDAO<T>;
        function LastRecord: iSimpleDAO<T>;
        function Delete(aField: String; aValue: String): iSimpleDAO<T>; overload;
        function DataSource(aDataSource: TDataSource): iSimpleDAO<T>;
        function Find(aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>; overload;
        function Find(var aList: TObjectList<T>; aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>; overload;
        procedure Find(aId: Integer); overload;
        function Find(aKey: String; aValue: Variant; aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>; overload;
        function SQL: iSimpleDAOSQLAttribute<T>;
    end;

    iSimpleDAOSQLAttribute<T: class> = interface
        ['{5DE6F977-336B-4142-ABD1-EB0173FFF71F}']
        function Fields(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function Where(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function WhereIn(aField, aValue: String): iSimpleDAOSQLAttribute<T>; overload;
        function OrderBy(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function GroupBy(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function Join(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function Join: String; overload;
        function Fields: String; overload;
        function Where: String; overload;
        function OrderBy: String; overload;
        function GroupBy: String; overload;
        function Clear: iSimpleDAOSQLAttribute<T>;
        // function &End: iSimpleDAO<T>;
        function PrimaryKey(aPKBanco: Boolean): String; overload;
        function Empresa: String; overload;
        function DeletCampo(aPKBanco: Boolean): String; overload;
        function FieldRecnoDelet(aFieldDoBanco: Boolean): String; overload;
        function OrderByTable: String; overload;
        function TableName: String; overload;
    end;

    iSimpleRTTI<T: class> = interface
        ['{EEC49F47-24AC-4D82-9BEE-C259330A8993}']
        function TableName(var aTableName: String): iSimpleRTTI<T>;
        function TableApi(var aTableAPi: String): iSimpleRTTI<T>;
        function TabelaXmlIndiceUnico(var pXmlIndiceUnico: String): iSimpleRTTI<T>;
        function TabelaXmlAlteracaoPorRecLock: Boolean;
        function OrderBy(var aOrderBy: String): iSimpleRTTI<T>;
        // function ClassName(var aClassName: String): iSimpleRTTI<T>;
        function Empresa(var aEmpresa: String): iSimpleRTTI<T>;

        // Campos
        function Fields(var aFields: String; pForXML: Boolean = False; pForXmlTag: String = ''): iSimpleRTTI<T>;
        function FieldsForXml_PUT_POST(var aFields: String; const alistFieldsForUpdate: TList<String>): iSimpleRTTI<T>;
        function DictionaryFields(var aDictionary: TDictionary<string, Variant>): iSimpleRTTI<T>;
        function DictionaryTypeFields(var aDictionary: TDictionary<string, TFieldType>): iSimpleRTTI<T>;
        function ListFields(var List: TList<String>): iSimpleRTTI<T>;
        function PrimaryKey(var aPK: String; aPKBanco: Boolean; pForXML: Boolean = False): iSimpleRTTI<T>;
        function PrimaryKeyValue(var aValeu: String): iSimpleRTTI<T>;
        function DeletCampo(var aCampoDelete: String; aaCampoDeleteBanco: Boolean): iSimpleRTTI<T>;
        function FieldRecnoDelet(var aFieldRecnoDelet: String; aFieldDoBanco: Boolean): iSimpleRTTI<T>;
        function FieldFiltro(var pListFiltro: String): iSimpleRTTI<T>;
        // function FieldList(var pList: TList<string>; aFieldDoBanco: Boolean): iSimpleRTTI<T>;
        procedure PegaListaDeCampos(var aLista: TList<string>);

        // Persistencia
        function Select(var aSelect: String; pTopSelect: Integer = 5000; pWithNolock: Boolean = True; pForXML: Boolean = False): iSimpleRTTI<T>;
        function Insert(var aInsert: String; var pDeuErro: Boolean): iSimpleRTTI<T>;
        function Update(var aUpdate: String; const alistFieldsNotRequest: TList<String>; var pDeuErro: Boolean; pForXML: Boolean = False; pTratarObrigatorio: Boolean = True): iSimpleRTTI<T>; overload;
        function Update(var aUpdate: String; const alistFieldsNotRequest: TList<String>): iSimpleRTTI<T>; overload;
        // function Param(var aParam: String): iSimpleRTTI<T>;
        function Where(var aWhere: String): iSimpleRTTI<T>;

        // Conversoes
        function DataSetToEntityList(aDataSet: TDataSet; var aList: TObjectList<T>): iSimpleRTTI<T>; overload;
        function DataSetToEntityList(aDataSet: TClientDataSet; var aList: TObjectList<T>): Boolean; overload;
        function DataSetToEntity(aDataSet: TDataSet; var aEntity: T): iSimpleRTTI<T>; overload;
        function DataSetToEntity(aDataSet: TClientDataSet; var aEntity: T): Boolean; overload;
        function DataSetToJSONArray(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONArray;
        function DataSetToJSONObject(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONObject;

        procedure JsonArrayToDataSet(const pJarray: TJSONArray; var pDataSet: TClientDataSet);
        procedure JsonArrayToObjectList(const pJarray: TJSONArray; var pList: TObjectList<T>);
        procedure EntityToDataSet(pEntity: T; var pDataSet: TClientDataSet);
        procedure EntityInsertToDataSet(pEntity: T; var pDataSet: TClientDataSet);
        procedure EntityDataStringToData(var pEntity: T);
        function EntityToString(pEntity: T): String;
        function JsonStringPToJsonArray(pJsonString: String; var pJsonArray: TJSONArray): Boolean;

        // Validacoes
        procedure FieldsNotRequest(ajObj: TJSONObject; var aListFieldsNotReq: TList<String>);
        function ValidarCampo(): Boolean; overload;
//        function ValidarCampo(var pErro: ISIATDRespostaPadrao): Boolean; overload;
        function CarregarValorPadrao(var aEntity: T): Boolean; overload;
//        function CarregarValorPadrao(var pErro: ISIATDRespostaPadrao; var aEntity: T): Boolean; overload;
        function XmlTratamento(var aEntity: T): Boolean;

        // Objetos
        procedure FreeLista(var pList: TObjectList<T>);
    end;

    iSimpleSQL<T> = interface
        ['{1590A7C6-6E32-4579-9E60-38C966C1EB49}']
        function InsertSql(var aSQL: String; var pDeuErro: Boolean): iSimpleSQL<T>;
        function Update(var aSQL: String; var aValue: String; const alistFieldsNotRequest: TList<String>): iSimpleSQL<T>;
        function Delete(var aSQL: String): iSimpleSQL<T>;
        function Select(var aSQL: String; aTop: Integer; aDistinct: Boolean): iSimpleSQL<T>;
        function SelectId(var aSQL: String): iSimpleSQL<T>;
        function Fields(aSQL: String): iSimpleSQL<T>;
        function Where(aSQL: String): iSimpleSQL<T>;
        function OrderBy(aSQL: String): iSimpleSQL<T>;
        function GroupBy(aSQL: String): iSimpleSQL<T>;
        function Join(aSQL: String): iSimpleSQL<T>;
        function LastID(var aSQL: String): iSimpleSQL<T>;
        function LastRecord(var aSQL: String): iSimpleSQL<T>;
        function PrimaryKey(var aSQL: String; aPKBanco: Boolean): iSimpleSQL<T>;
        function Empresa(var aEmpresa: String): iSimpleSQL<T>;
        function DeletCampo(var aSQL: String; aPKBanco: Boolean): iSimpleSQL<T>;
        function FieldRecnoDelet(var aSQL: String; aFieldDoBanco: Boolean): iSimpleSQL<T>;
    end;

    iSimpleQuery = interface
        ['{6DCCA942-736D-4C66-AC9B-94151F14853A}']
        function SQL: TStrings;
        function Params: TParams;
        function ExecSQL: iSimpleQuery; overload;
        function ExecSQL(pQuery: String): iSimpleQuery; overload;
        function dataSet: TDataSet;
        function Open(aSQL: String): iSimpleQuery; overload;
        function Open: iSimpleQuery; overload;
    end;

implementation

end.
