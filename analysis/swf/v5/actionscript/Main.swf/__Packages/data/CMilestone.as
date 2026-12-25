class data.CMilestone
{
   var id;
   var slider_arr;
   function CMilestone(__xml, __id)
   {
      this.id = __id;
      this.slider_arr = new Array();
      this.setData(__xml);
   }
   function setData(__xmlA)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(new XML(__xmlA),"slide",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"txt",true);
      var _loc6_ = _loc4_.firstChild != null ? String(_loc4_.firstChild.nodeValue).toUpperCase() : "";
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"id","");
      var _loc3_ = this.getSlideById(_loc5_);
      if(_loc3_ == null)
      {
         _loc3_ = {id:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"id",""),ord:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"ord","").split("_")[1],name:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"name",""),url:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"url",""),mes:_loc6_,zone:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"zone",""),voice:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"voice",""),time:utils.xml.CXMLUtils.getAttributeAsNumber(_loc2_,"t",30)};
         this.slider_arr.push(_loc3_);
      }
      else
      {
         _loc3_.mes = _loc6_;
         _loc3_.name = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"name",_loc3_.name);
      }
      return _loc3_;
   }
   function getSlideArray(Void)
   {
      return this.slider_arr;
   }
   function getSlideById(__id)
   {
      var _loc3_ = this.slider_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.slider_arr[_loc2_].id == __id)
         {
            return this.slider_arr[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
