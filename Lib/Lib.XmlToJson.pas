unit Lib.XmlToJson;

{
  Made by Ronald Rodrigues Farias
}
interface

uses
    xmldoc,
    Xml.XMLIntf,
    system.json,
    system.Variants,
    system.VarUtils,
    sysutils,
    dbxjson,
    system.Classes,
    Winapi.Windows;

function xml_to_json(AXML: IXMLNode): string; overload;
// USADO COMO AUX INTERNO DE XML_TO_JSON, COMPARTILHA OS PONTEIROS COM OS ATRIBUTOS
procedure add_attributes_in_jsonObject(AXML: IXMLNode; AJSONTarget: TJSONObject);

function XMLPegaValor(XMLNode: IXMLNode; pElementoNome: String; var pValue: String): Boolean; overload;
function XMLPegaValor(const pXml: String; pNoRaiz, pElementoNome: String; var pValue: String): Boolean; overload;

implementation

uses
    Winapi.ActiveX;

procedure add_attributes_in_jsonObject(AXML: IXMLNode; AJSONTarget: TJSONObject);
var
    odata: String;
    j: integer;
begin
    if AXML.AttributeNodes.Count > 0 then
    begin
        for j := 0 to AXML.AttributeNodes.Count - 1 do
        begin
            odata := AXML.AttributeNodes.Nodes[j].Text;
            if VarIsNull(odata) then
                odata := '';

            AJSONTarget.AddPair('_' + AXML.AttributeNodes.Nodes[j].NodeName, odata);
        end;
    end;
end;

// PARSE XML TO JSON
function xml_to_json(AXML: IXMLNode): string;
var
    oJS: TJSONObject;
    oJSListCollection: TJSONArray;
    i, j: integer;
    // odata: OleVariant;
    svalue: string;
begin
    oJS := nil;
    try
        try
            oJS := TJSONObject.Create;

            add_attributes_in_jsonObject(AXML, oJS);

            for i := 0 to AXML.ChildNodes.Count - 1 do
            begin
                if AXML.ChildNodes.Nodes[i].Collection <> nil then
                begin
                    oJSListCollection := TJSONArray.Create;
                    try
                        for j := 0 to AXML.ChildNodes.Nodes[i].Collection.Count - 1 do
                        begin
                            svalue := xml_to_json(AXML.ChildNodes.Nodes[i].Collection.Nodes[j]).replace('"{', '{').replace('}"', '}');
                            oJSListCollection.Add(svalue);
                        end;
                        Result := oJSListCollection.ToJSON;
                    finally
                        // dando free no oJS pois por causa do exit, seu free não é executado no fim da rotina, então ele acaba sendo criado a toa no inicio da função;
                        try
                            FreeAndNil(oJSListCollection);
                        except
                        end;

                        try
                            FreeAndNil(oJS);
                        except
                        end;
                    end;
                    Exit;
                end
                else if (AXML.ChildNodes.Nodes[i].NodeType = ntElement) then
                begin
                    if AXML.ChildNodes.Nodes[i].ChildNodes.Count = 1 then
                    begin
                        // SE O NÓ FOR UM TEXTO
                        if (AXML.ChildNodes.Nodes[i].ChildNodes.First.NodeType = ntText) then
                        begin
                            oJS.AddPair(AXML.ChildNodes.Nodes[i].NodeName, AXML.ChildNodes.Nodes[i].ChildNodes.First.Text);
                        end
                        else if (AXML.ChildNodes.Nodes[i].ChildNodes.First.NodeType = ntCData) then
                        begin
                            oJS.AddPair(AXML.ChildNodes.Nodes[i].NodeName, QuotedStr(AXML.ChildNodes.Nodes[i].ChildNodes.First.Text));
                        end
                        else // SENÃO, CHAMAR RECURSIVO
                            if (AXML.ChildNodes.Nodes[i].HasChildNodes) or (AXML.ChildNodes.Nodes[i].AttributeNodes.Count > 0) then
                                oJS.AddPair(AXML.ChildNodes.Nodes[i].NodeName, xml_to_json(AXML.ChildNodes.Nodes[i]))
                            else
                                oJS.AddPair(AXML.ChildNodes.Nodes[i].NodeName, '');
                    end
                    else // SENÃO, CHAMAR RECURSIVO
                        if (AXML.ChildNodes.Nodes[i].HasChildNodes) or (AXML.ChildNodes.Nodes[i].AttributeNodes.Count > 0) then
                            oJS.AddPair(AXML.ChildNodes.Nodes[i].NodeName, xml_to_json(AXML.ChildNodes.Nodes[i]))
                        else
                            oJS.AddPair(AXML.ChildNodes.Nodes[i].NodeName, '');
                end;
            end;
            // CORREÇÃO DA EXTRAÇÃO
            Result := oJS.ToJSON.replace('\', '').replace('"[', '[').replace(']"', ']').replace('"{', '{').replace('}"', '}').replace('"DELET"', '"D_E_L_E_T_"');

        except
            on E: Exception do
        end;
    finally
        try
            if oJS <> nil then
                FreeAndNil(oJS);
        except
        end;
    end;

end;

function XMLPegaValor(XMLNode: IXMLNode; pElementoNome: String; var pValue: String): Boolean; overload;
var
    i: integer;
begin
    Result := false;
    try
        if XMLNode.NodeType <> ntElement then
            Exit;

        if LowerCase(XMLNode.NodeName) = LowerCase(pElementoNome) then
        begin
            Result := True;
            if VarIsNull(XMLNode.NodeValue) then
                pValue := XMLNode.Text
            else
                pValue := XMLNode.NodeValue;
            Exit;
        end;

        if XMLNode.HasChildNodes then
        begin
            for i := 0 to XMLNode.ChildNodes.Count - 1 do
            begin
                Result := XMLPegaValor(XMLNode.ChildNodes[i], pElementoNome, pValue);
                if Result then
                    Exit;
            end;
        end;
    except
        on E: Exception do
        begin

        end;
    end;
end;

function XMLPegaValor(const pXml: String; pNoRaiz, pElementoNome: String; var pValue: String): Boolean; overload;
var
    LDocument: IXMLDocument;
    LNodeElement, XMLNode: IXMLNode;
    i: integer;
begin
    try
        Result := false;
        pValue := '';
        CoInitialize(nil);
        LDocument := TXMLDocument.Create(nil);
        LDocument.LoadFromXML(AnsiString(pXml));

        { Find a specific node. }
        LNodeElement := LDocument.ChildNodes.FindNode(pNoRaiz);

        if (LNodeElement <> nil) then
        begin
            { Get a specific attribute. }
            if (LNodeElement.HasAttribute(pElementoNome)) then
            begin
                pValue := LNodeElement.Attributes[pElementoNome];
                Result := True;
                Exit;
            end;

            { Traverse child nodes. }
            for i := 0 to LNodeElement.ChildNodes.Count - 1 do
            begin
                XMLNode := LNodeElement.ChildNodes.Get(i);
                { Check whether the node is text element. }
                if XMLNode.NodeName = pElementoNome then
                begin
                    Result := True;
                    if VarIsNull(XMLNode.NodeValue) then
                        pValue := XMLNode.Text
                    else
                        pValue := XMLNode.NodeValue;
                    Exit;
                end;
            end;
        end;

        if not Result then
            Result := XMLPegaValor(LDocument.DocumentElement, pElementoNome, pValue);
    finally
        CoUninitialize;
    end;
end;

end.
