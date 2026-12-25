class controls.formators.CFormat
{
   var root;
   var wrong_arr;
   function CFormat(__owner)
   {
      super();
      this.root = __owner;
   }
   function initVoc(__xml)
   {
      this.wrong_arr = new Array();
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(__xml,"word",true);
      var _loc5_ = _loc4_.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = _loc4_[_loc2_].attributes.txt;
         this.wrong_arr.push(_loc3_.toLowerCase());
         _loc2_ = _loc2_ + 1;
      }
   }
   function noSpaces(__txt)
   {
      var _loc2_ = __txt.text;
      var _loc1_ = 0;
      while(_loc2_.charAt(_loc1_) == " ")
      {
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_.substring(_loc1_);
      _loc1_ = _loc2_.length - 1;
      while(_loc2_.charAt(_loc1_) == " ")
      {
         _loc1_ = _loc1_ - 1;
      }
      _loc2_ = _loc2_.substring(0,_loc1_ + 1);
      __txt.text = _loc2_;
      return _loc2_;
   }
   function checkNaughty(__txt)
   {
      var _loc9_ = this.noSpaces(__txt).toLowerCase();
      var _loc10_ = this.wrong_arr.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc5_;
      var _loc4_;
      while(_loc2_ < _loc10_)
      {
         _loc3_ = _loc9_.indexOf(this.wrong_arr[_loc2_]);
         if(_loc3_ > -1)
         {
            this.root.cteateTempFocus();
            _loc5_ = this.root.MsgMng.getMsgById("naughty");
            _loc4_ = {txt:__txt,start:_loc3_,end:_loc3_ + this.wrong_arr[_loc2_].length};
            this.root.popupMng_mc.openPopup("small",_loc5_,0,this,"setSlectionWrong",_loc4_,"setSlectionWrong");
            return false;
         }
         _loc2_ = _loc2_ + 1;
      }
      return true;
   }
   function setSlectionWrong(__obj)
   {
      Selection.setFocus(__obj.txt);
      Selection.setSelection(__obj.start,__obj.end);
   }
   function triadFormatter(__n)
   {
      var _loc5_ = ",";
      var _loc3_ = "";
      var _loc8_ = "";
      if(__n == undefined)
      {
         return _loc3_;
      }
      var _loc6_ = __n;
      if(_loc6_ < 0)
      {
         _loc8_ = "-";
         _loc6_ = Math.abs(_loc6_);
      }
      var _loc7_ = Math.round(100 * (_loc6_ % 1));
      var _loc4_ = String(Math.floor(_loc6_));
      var _loc2_ = _loc4_.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc2_)
      {
         _loc3_ += _loc4_.substr(_loc1_,1);
         if((_loc2_ - (_loc1_ + 1)) % 3 == 0 && _loc1_ + 1 != _loc2_)
         {
            _loc3_ += _loc5_;
         }
         _loc1_ = _loc1_ + 1;
      }
      if(_loc7_ > 0)
      {
         if(_loc7_ < 10)
         {
            _loc3_ += ".0" + String(_loc7_);
         }
         else
         {
            _loc3_ += "." + String(_loc7_);
         }
      }
      _loc3_ = _loc8_ + _loc3_;
      return _loc3_;
   }
}
