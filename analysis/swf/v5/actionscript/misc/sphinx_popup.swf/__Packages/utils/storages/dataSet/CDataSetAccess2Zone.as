class utils.storages.dataSet.CDataSetAccess2Zone
{
   var access_array;
   var id;
   var xmlData;
   function CDataSetAccess2Zone(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","");
      this.xmlData = xml;
      this.access_array = new Array();
      var _loc2_ = 0;
      while(_loc2_ < xml.childNodes.length)
      {
         if(xml.childNodes[_loc2_].nodeName.toLowerCase() == "bitty")
         {
            this.access_array.push(xml.childNodes[_loc2_].attributes.type);
         }
         _loc2_ = _loc2_ + 1;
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
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.access_array[_loc2_] == sId)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
}
