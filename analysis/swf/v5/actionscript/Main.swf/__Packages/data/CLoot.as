class data.CLoot
{
   var id;
   var name;
   var xmlData;
   function CLoot(xml)
   {
      this.id = "";
      this.name = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name",this.name).toUpperCase();
   }
}
