class data.CPostcard
{
   var cost;
   var id;
   var url;
   var xmlData;
   var zone;
   function CPostcard(xml)
   {
      this.id = "";
      this.url = "";
      this.cost = "";
      this.zone = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url",this.url);
      this.cost = utils.xml.CXMLUtils.getAttributeAsString(xml,"cost",this.cost);
      this.zone = utils.xml.CXMLUtils.getAttributeAsString(xml,"zone",this.zone);
   }
}
