class utils.storages.dataSet.CDataSetStores
{
   function CDataSetStores(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", "");
      this.xmlData = xml;
   }
}
