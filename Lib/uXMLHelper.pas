unit uXMLHelper;

interface

uses
  System.SysUtils,
  Xml.XMLIntf,
  Xml.XMLDoc,
  Xml.xmldom;

function LoadXMLFromString(const AXML: string): IXMLDocument;
function FindNodeText(const AParent: IXMLNode; const ANodeName: string): string;

implementation

function LoadXMLFromString(const AXML: string): IXMLDocument;
var
  XML: IXMLDocument;
begin
  XML := TXMLDocument.Create(nil);

  // CORRETO para Delphi 12.3
  XML.DOMVendorID := sADOM4XML;

  XML.Options := [doNodeAutoIndent];
  XML.ParseOptions := [poResolveExternals];
  XML.Active := False;

  XML.LoadFromXML(AXML);
  XML.Active := True;

  Result := XML;
end;

function FindNodeText(const AParent: IXMLNode; const ANodeName: string): string;
var
  N: IXMLNode;
begin
  Result := '';
  if AParent = nil then Exit;

  N := AParent.ChildNodes.FindNode(ANodeName);
  if N <> nil then
    Result := N.Text;
end;

initialization
  // Força ADOM como padrão global
  DefaultDOMVendor := sADOM4XML;

end.

