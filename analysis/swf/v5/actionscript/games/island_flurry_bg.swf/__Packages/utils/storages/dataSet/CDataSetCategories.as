class utils.storages.dataSet.CDataSetCategories
{
   var data_xml;
   var iconurl;
   var id;
   var name;
   var type;
   function CDataSetCategories(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.data_xml = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.type = utils.xml.CXMLUtils.getAttributeAsString(xml,"type","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","").toUpperCase();
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl","");
   }
   function updateXML(__name)
   {
      this.name = __name;
      this.data_xml.attributes.name = __name;
   }
}
