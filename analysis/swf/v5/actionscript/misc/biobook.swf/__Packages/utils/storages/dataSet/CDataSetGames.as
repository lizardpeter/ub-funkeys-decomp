class utils.storages.dataSet.CDataSetGames
{
   var help;
   var iconurl;
   var id;
   var mp;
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
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","").toUpperCase();
      this.score = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"score",0);
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl","");
      this.mp = utils.xml.CXMLUtils.getAttributeAsString(xml,"mp","0");
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml,"txt",true);
      this.help = _loc3_ != null ? _loc3_.firstChild.nodeValue.toString().toUpperCase() : "";
      this.xmlData = xml;
   }
   function updateXML(__txt)
   {
      this.help = __txt;
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"txt",true);
      _loc2_.firstChild.nodeValue = _loc2_.firstChild != null ? __txt : "";
   }
}
