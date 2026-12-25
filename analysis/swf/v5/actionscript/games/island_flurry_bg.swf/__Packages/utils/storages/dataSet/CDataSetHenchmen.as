class utils.storages.dataSet.CDataSetHenchmen
{
   var id;
   var name;
   var url;
   var xmlData;
   var zone;
   function CDataSetHenchmen(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","").toUpperCase();
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url","");
      this.zone = utils.xml.CXMLUtils.getAttributeAsString(xml,"zone","");
   }
}
