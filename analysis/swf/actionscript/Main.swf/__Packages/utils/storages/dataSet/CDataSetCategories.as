class utils.storages.dataSet.CDataSetCategories
{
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
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.type = utils.xml.CXMLUtils.getAttributeAsString(xml,"type","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","");
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl","");
   }
}
