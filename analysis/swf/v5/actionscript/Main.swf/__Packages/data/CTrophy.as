class data.CTrophy
{
   var gameid;
   var id;
   var name;
   var url;
   var xmlData;
   function CTrophy(xml)
   {
      this.id = "";
      this.url = "";
      this.name = "";
      this.gameid = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url",this.url);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name",this.name).toUpperCase();
      this.gameid = utils.xml.CXMLUtils.getAttributeAsString(xml,"gameid",this.gameid);
   }
}
