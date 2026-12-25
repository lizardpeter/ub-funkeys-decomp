class utils.storages.dataSet.CDataSetTrophies
{
   var id;
   var name;
   var url;
   var xmlData;
   function CDataSetTrophies(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","");
      this.xmlData = xml;
   }
}
