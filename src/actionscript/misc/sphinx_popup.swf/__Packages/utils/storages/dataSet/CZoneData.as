class utils.storages.dataSet.CZoneData
{
   function CZoneData(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", "");
      this.sName = utils.xml.CXMLUtils.getAttributeAsString(xml, "name", "").toUpperCase();
      this.sAcronym = utils.xml.CXMLUtils.getAttributeAsString(xml, "acr", "").toUpperCase();
      this.nSeries = Number(utils.xml.CXMLUtils.getAttributeAsString(xml, "series", "1"));
      this.setAccess(utils.xml.CXMLUtils.findChildByName(xml, "access", true));
      this.xData = xml;
   }
   function setAccess(xml)
   {
      this.xAccess = xml;
      this.aAccess = new Array();
      var _loc4_ = this.xAccess.childNodes.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = this.xAccess.childNodes[_loc2_];
         if(_loc3_.nodeName.toLowerCase() == "funkey")
         {
            this.aAccess.push(_loc3_.attributes.id);
         }
      }
   }
   function getAccess(Void)
   {
      return this.aAccess;
   }
   function checkAccess(sId)
   {
      var _loc3_ = this.aAccess.length;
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
         if(this.aAccess[_loc2_] == sId)
         {
            return true;
         }
      }
      return false;
   }
}
