class utils.storages.dataSet.CDataSetMusics
{
   var id;
   var url;
   var xmlData;
   function CDataSetMusics(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url","");
      this.xmlData = xml;
   }
}
