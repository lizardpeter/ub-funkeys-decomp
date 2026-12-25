class data.CGem
{
   function CGem(xml)
   {
      this.id = "";
      this.name = "";
      this.url = "";
      this.shardurl = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", this.id);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml, "name", this.name);
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml, "url", this.url);
      this.shardurl = utils.xml.CXMLUtils.getAttributeAsString(xml, "shardurl", this.shardurl);
   }
}
