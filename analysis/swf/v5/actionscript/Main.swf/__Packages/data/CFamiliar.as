class data.CFamiliar
{
   var funkID;
   var iconurl;
   var id;
   var info;
   var name;
   var url;
   var xmlData;
   function CFamiliar(xml)
   {
      this.id = "";
      this.name = "";
      this.url = "";
      this.iconurl = "";
      this.funkID = "";
      this.info = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"id",this.id);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"name",this.name).toUpperCase();
      this.url = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"f",this.url);
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"i",this.iconurl);
      this.funkID = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"fid",this.funkID);
      this.info = utils.xml.CXMLUtils.findChildByName(this.xmlData,"info",true).firstChild.nodeValue;
      this.info = this.info != null ? String(this.info).toUpperCase() : "";
   }
}
