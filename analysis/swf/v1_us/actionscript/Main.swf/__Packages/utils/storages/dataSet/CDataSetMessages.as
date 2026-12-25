class utils.storages.dataSet.CDataSetMessages
{
   var id;
   var message;
   var type;
   function CDataSetMessages(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.type = utils.xml.CXMLUtils.getAttributeAsString(xml,"type","");
      this.message = utils.xml.CXMLUtils.getAttributeAsString(xml,"message","");
   }
}
