class data.CFunkey
{
   function CFunkey(xml)
   {
      this.id = "";
      this.url = "";
      this.name = "";
      this.mega = false;
      this.series = "1";
      this.rarity = "0";
      this.special = "0";
      this.ms = "";
      this.description = "";
      this.dirt5_url = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", this.id);
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml, "url", this.url);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml, "name", this.name).toUpperCase();
      this.mega = utils.xml.CXMLUtils.getAttributeAsBoolean(xml, "mega", this.mega);
      this.series = utils.xml.CXMLUtils.getAttributeAsString(xml, "series", this.series);
      this.rarity = utils.xml.CXMLUtils.getAttributeAsString(xml, "rarity", this.rarity);
      this.special = utils.xml.CXMLUtils.getAttributeAsString(xml, "sp", this.special);
      this.ms = utils.xml.CXMLUtils.getAttributeAsString(xml, "ms", this.ms);
      this.codex = utils.xml.CXMLUtils.getAttributeAsString(xml, "codex", this.codex);
      this.dirt5_url = this.special != "0" ? this.url : utils.xml.CXMLUtils.getAttributeAsString(xml, "dirt5", this.dirt5_url);
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(xml, "txt", true);
      this.description = _loc8_.firstChild == null ? this.description : String(_loc8_.firstChild.nodeValue).toUpperCase();
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(xml, "phrases", true);
      if(_loc6_ != null)
      {
         this.aBotChat = new Array();
         _loc7_ = _loc6_.childNodes.length;
         for(_loc2_ = 0; _loc2_ < _loc7_; _loc2_++)
         {
            _loc3_ = _loc6_.childNodes[_loc2_];
            this.aBotChat.push({id: utils.xml.CXMLUtils.getAttributeAsString(_loc3_, "id", ""), phrase: String(_loc3_.firstChild.nodeValue).toUpperCase()});
         }
      }
   }
}
