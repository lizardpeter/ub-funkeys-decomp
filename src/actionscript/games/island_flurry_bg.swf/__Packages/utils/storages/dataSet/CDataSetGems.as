class utils.storages.dataSet.CDataSetGems
{
   function CDataSetGems(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", "");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml, "name", "");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml, "url", "");
      this.shardurl = utils.xml.CXMLUtils.getAttributeAsString(xml, "shardurl", "");
      this.xmlData = xml;
   }
}
