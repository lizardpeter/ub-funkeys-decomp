class utils.storages.dataSet.CDataSetBitties
{
   var description;
   var id;
   var mega;
   var name;
   var rarity;
   var series;
   var url;
   var xmlData;
   function CDataSetBitties(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","");
      this.mega = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"mega",false);
      this.series = utils.xml.CXMLUtils.getAttributeAsString(xml,"series","1");
      this.rarity = utils.xml.CXMLUtils.getAttributeAsString(xml,"rarity","0");
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml,"description",true);
      this.description = _loc3_.firstChild != null ? _loc3_.firstChild.nodeValue.toString() : "";
   }
}
