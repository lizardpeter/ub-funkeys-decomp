class utils.storages.dataSet.CDataSetMessages
{
   var data_xml;
   var id;
   var message;
   function CDataSetMessages(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.data_xml = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.message = utils.xml.CXMLUtils.getAttributeAsString(xml,"txt","").toUpperCase();
   }
   function updateXML(__txt)
   {
      this.message = __txt;
      this.data_xml.attributes.txt = __txt;
   }
}
