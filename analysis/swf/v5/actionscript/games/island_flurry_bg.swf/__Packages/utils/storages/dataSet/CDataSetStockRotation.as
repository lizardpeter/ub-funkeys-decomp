class utils.storages.dataSet.CDataSetStockRotation
{
   var id;
   var name;
   var percent;
   var time;
   var xmlData;
   function CDataSetStockRotation(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","").toUpperCase();
      this.time = utils.xml.CXMLUtils.getAttributeAsString(xml,"time","");
      this.percent = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"percent",0);
   }
}
