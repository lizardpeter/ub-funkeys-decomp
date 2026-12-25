class data.CFXSound
{
   var id;
   var url;
   var xmlData;
   function CFXSound(xml)
   {
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url","");
   }
}
