class utils.storages.dataSet.CDataSetGames
{
   function CDataSetGames(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", "");
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml, "url", "");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml, "name", "").toUpperCase();
      this.score = utils.xml.CXMLUtils.getAttributeAsNumber(xml, "score", 0);
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml, "iconurl", "");
      this.mp = utils.xml.CXMLUtils.getAttributeAsString(xml, "mp", "0");
      this.zone = utils.xml.CXMLUtils.getAttributeAsString(xml, "zone", "");
      this.series = utils.xml.CXMLUtils.getAttributeAsString(xml, "series", "1");
      this._aAccess = new Array();
      this.setAccess(utils.xml.CXMLUtils.findChildByName(xml, "access", true));
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml, "txt", true);
      this.help = _loc3_ == null ? "" : _loc3_.firstChild.nodeValue.toString().toUpperCase();
      this.xmlData = xml;
   }
   function updateXML(__txt)
   {
      this.help = __txt;
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData, "txt", true);
      _loc2_.firstChild.nodeValue = _loc2_.firstChild == null ? "" : __txt;
   }
   function setAccess(xAccess)
   {
      this._xAccess = xAccess;
      this._aAccess = new Array();
      var _loc3_ = this._xAccess.childNodes.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this._aAccess.push(this._xAccess.childNodes[_loc2_].attributes.type);
      }
   }
   function getAccess(Void)
   {
      return this._aAccess;
   }
   function checkAccess(sId)
   {
      var _loc3_ = this._aAccess.length;
      if(_loc3_ == 0)
      {
         return true;
      }
      if(sId == null || sId == "")
      {
         return false;
      }
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this._aAccess[_loc2_] == sId)
         {
            return true;
         }
      }
      return false;
   }
}
