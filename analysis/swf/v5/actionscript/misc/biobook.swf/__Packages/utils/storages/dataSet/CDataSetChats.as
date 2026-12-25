class utils.storages.dataSet.CDataSetChats
{
   var iconurl;
   var id;
   var name;
   var xmlData;
   function CDataSetChats(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","").toUpperCase();
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl","");
      this.xmlData = xml;
   }
}
