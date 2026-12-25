class data.CMood
{
   var fp;
   var iconurl;
   var id;
   var info;
   var name;
   var url;
   var xmlData;
   function CMood(xml)
   {
      this.id = "";
      this.name = "";
      this.url = "";
      this.iconurl = "";
      this.info = "";
      this.fp = null;
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"id",this.id);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"name",this.name).toUpperCase();
      this.url = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"f",this.url);
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"i",this.url);
      this.fp = this.xmlData.attributes.fp != null ? parseInt(this.xmlData.attributes.fp) : null;
      this.info = utils.xml.CXMLUtils.findChildByName(this.xmlData,"info",true).firstChild.nodeValue;
      this.info = this.info != null ? String(this.info).toUpperCase() : "";
   }
}
