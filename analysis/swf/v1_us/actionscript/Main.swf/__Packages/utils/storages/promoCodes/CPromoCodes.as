class utils.storages.promoCodes.CPromoCodes
{
   var code_arr;
   var data_xml;
   function CPromoCodes(__xml)
   {
      this.data_xml = __xml;
      this.parseXml();
   }
   function parseXml(Void)
   {
      this.code_arr = new Array();
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(this.data_xml,"promocode",true);
      var _loc5_ = _loc4_.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc2_],"value","").toLowerCase();
         if(_loc3_ != "")
         {
            this.code_arr[_loc3_] = _loc4_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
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
         return undefined;
      }
      return XMLNode(this.code_arr[__code]);
   }
}
