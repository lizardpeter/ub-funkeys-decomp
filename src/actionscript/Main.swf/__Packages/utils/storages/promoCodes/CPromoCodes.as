class utils.storages.promoCodes.CPromoCodes
{
   function CPromoCodes(__xml)
   {
      this.data_xml = __xml;
      this.parseXml();
   }
   function parseXml(Void)
   {
      this.code_arr = new Array();
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(this.data_xml, "promocode", true);
      var _loc5_ = _loc4_.length;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc2_], "value", "").toLowerCase();
         if(_loc3_ == "")
         {
         }
         else
         {
            this.code_arr[_loc3_] = _loc4_[_loc2_];
         }
      }
   }
   function getCodesArr(Void)
   {
      return this.code_arr;
   }
   function checkCode(__code)
   {
      __code = __code.toLowerCase();
      if(__code == "" || __code == "undefined")
      {
         return;
      }
      return <XMLNode>(this.code_arr[__code]);
   }
}
