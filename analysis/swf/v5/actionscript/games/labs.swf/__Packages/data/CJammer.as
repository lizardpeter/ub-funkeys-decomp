class data.CJammer
{
   var iconurl;
   var id;
   var name;
   var url;
   var xmlData;
   function CJammer(xml)
   {
      this.id = "";
      this.name = "";
      this.url = "";
      this.iconurl = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name",this.name).toUpperCase();
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"f",this.url);
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"i",this.iconurl);
   }
}
