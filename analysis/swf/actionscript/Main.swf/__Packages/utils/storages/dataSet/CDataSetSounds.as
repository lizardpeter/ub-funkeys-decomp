class utils.storages.dataSet.CDataSetSounds
{
   var id;
   var url;
   var xmlData;
   function CDataSetSounds(xml)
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
