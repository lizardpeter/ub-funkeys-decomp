class utils.storages.dataSet.CDataSetHelps
{
   var id;
   var mes;
   var xmlData;
   function CDataSetHelps(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.mes = utils.xml.CXMLUtils.getAttributeAsString(xml,"mes","");
      this.xmlData = xml;
   }
}
