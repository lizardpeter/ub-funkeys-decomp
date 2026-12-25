class data.CItemsCategory
{
   var iconurl;
   var id;
   var name;
   var trunk;
   var type;
   var xmlData;
   function CItemsCategory(xData)
   {
      this.id = "";
      this.type = "";
      this.name = "";
      this.iconurl = "";
      this.trunk = false;
      this.setData(xData);
   }
   function setData(xData)
   {
      this.xmlData = xData;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"id",this.id);
      this.type = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"type",this.type);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"name",this.name).toUpperCase();
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"iconurl",this.iconurl);
      this.trunk = Boolean(parseInt(utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"trunk","0")));
   }
}
