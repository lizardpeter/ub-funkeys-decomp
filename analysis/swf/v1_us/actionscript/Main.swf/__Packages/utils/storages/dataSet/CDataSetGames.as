class utils.storages.dataSet.CDataSetGames
{
   var help;
   var iconurl;
   var id;
   var name;
   var score;
   var url;
   var xmlData;
   function CDataSetGames(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","");
      this.score = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"score",0);
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl","");
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml,"help",true);
      this.help = _loc3_ != null ? _loc3_.firstChild.nodeValue.toString() : "";
      this.xmlData = xml;
   }
}
