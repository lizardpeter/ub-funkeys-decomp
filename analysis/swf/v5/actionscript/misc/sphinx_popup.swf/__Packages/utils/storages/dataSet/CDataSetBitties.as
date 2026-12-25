class utils.storages.dataSet.CDataSetBitties
{
   var aBotChat;
   var description;
   var dirt5_url;
   var id;
   var mega;
   var ms;
   var name;
   var rarity;
   var series;
   var special;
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
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","").toUpperCase();
      this.mega = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"mega",false);
      this.series = utils.xml.CXMLUtils.getAttributeAsString(xml,"series","1");
      this.rarity = utils.xml.CXMLUtils.getAttributeAsString(xml,"rarity","0");
      this.special = utils.xml.CXMLUtils.getAttributeAsString(xml,"sp","0");
      this.ms = utils.xml.CXMLUtils.getAttributeAsString(xml,"ms","");
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(xml,"txt",true);
      this.description = _loc8_.firstChild != null ? _loc8_.firstChild.nodeValue.toString().toUpperCase() : "";
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(xml,"phrases",true);
      var _loc7_;
      var _loc2_;
      var _loc3_;
      var _loc5_;
      if(_loc6_ != null)
      {
         this.aBotChat = new Array();
         _loc7_ = _loc6_.childNodes.length;
         _loc2_ = 0;
         while(_loc2_ < _loc7_)
         {
            _loc3_ = _loc6_.childNodes[_loc2_];
            var id = utils.xml.CXMLUtils.getAttributeAsString(_loc3_,"id","");
            _loc5_ = _loc3_.firstChild.nodeValue.toString().toUpperCase();
            this.aBotChat.push({id:id,phrase:_loc5_});
            _loc2_ = _loc2_ + 1;
         }
      }
      this.dirt5_url = this.special == "0" ? utils.xml.CXMLUtils.getAttributeAsString(xml,"dirt5","") : this.url;
   }
   function updateXML(__name, __txt)
   {
      if(__name != "" && this.name != null)
      {
         this.name = __name;
         this.xmlData.attributes.name = __name;
      }
      var _loc3_;
      if(__txt != "" && __txt != null)
      {
         this.description = __txt;
         _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"txt",true);
         _loc3_.firstChild.nodeValue = _loc3_.firstChild != null ? __txt : "";
      }
   }
}
