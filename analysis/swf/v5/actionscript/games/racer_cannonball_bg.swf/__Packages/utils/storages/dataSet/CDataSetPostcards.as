class utils.storages.dataSet.CDataSetPostcards
{
   var cost;
   var id;
   var url;
   var xmlData;
   var zone;
   function CDataSetPostcards(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url","");
      this.cost = utils.xml.CXMLUtils.getAttributeAsString(xml,"cost","");
      this.zone = utils.xml.CXMLUtils.getAttributeAsString(xml,"zone","");
      this.xmlData = xml;
   }
}
