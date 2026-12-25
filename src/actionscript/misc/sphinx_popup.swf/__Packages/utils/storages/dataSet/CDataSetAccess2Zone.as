class utils.storages.dataSet.CDataSetAccess2Zone
{
   function CDataSetAccess2Zone(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "name", "");
      this.xmlData = xml;
      this.access_array = new Array();
      for(var _loc2_ = 0; _loc2_ < xml.childNodes.length; _loc2_++)
      {
         if(xml.childNodes[_loc2_].nodeName.toLowerCase() == "bitty")
         {
            this.access_array.push(xml.childNodes[_loc2_].attributes.type);
         }
      }
   }
   function checkAccess(sId)
   {
      var _loc3_ = this.access_array.length;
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
         if(this.access_array[_loc2_] == sId)
         {
            return true;
         }
      }
      return false;
   }
}
