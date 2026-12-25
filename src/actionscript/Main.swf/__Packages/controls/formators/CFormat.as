class controls.formators.CFormat
{
   function CFormat(__owner)
   {
      super();
      this.root = __owner;
   }
   function initVoc(__xml)
   {
      this.wrong_arr = new Array();
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(__xml, "word", true);
      var _loc5_ = _loc4_.length;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         _loc3_ = _loc4_[_loc2_].attributes.txt;
         this.wrong_arr.push(_loc3_.toUpperCase());
      }
   }
   function noSpaces(__txt)
   {
      var _loc2_ = this.noSpacesByStr(__txt.text);
      __txt.text = _loc2_;
      return _loc2_;
   }
   function noSpacesByStr(__str)
   {
      for(var _loc1_ = 0; __str.charAt(_loc1_) == " "; _loc1_++)
      {
      }
      __str = __str.substring(_loc1_);
      for(_loc1_ = __str.length - 1; __str.charAt(_loc1_) == " "; _loc1_--)
      {
      }
      __str = __str.substring(0, _loc1_ + 1);
      return __str;
   }
   function noSpacesStr(__str)
   {
      var _loc2_ = __str;
      for(var _loc1_ = 0; _loc2_.charAt(_loc1_) == " "; _loc1_++)
      {
      }
      _loc2_ = _loc2_.substring(_loc1_);
      for(_loc1_ = _loc2_.length - 1; _loc2_.charAt(_loc1_) == " "; _loc1_--)
      {
      }
      _loc2_ = _loc2_.substring(0, _loc1_ + 1);
      return _loc2_;
   }
   function checkNaughty(__txt) /*: 12 11 */
   {
      var _loc9_ = this.noSpaces(__txt).toUpperCase();
      var _loc10_ = this.wrong_arr.length;
      for(var _loc2_ = 0; _loc2_ < _loc10_; _loc2_++)
      {
         _loc3_ = _loc9_.indexOf(this.wrong_arr[_loc2_]);
         if(_loc3_ > -1)
         {
            this.root.cteateTempFocus();
            _loc5_ = this.root.MsgMng.getMsgById("naughty");
            _loc4_ = {txt: __txt, start: _loc3_, end: _loc3_ + this.wrong_arr[_loc2_].length};
            this.root.popupMng_mc.openPopup("small", _loc5_, 0, this, "setSlectionWrong", _loc4_, "setSlectionWrong");
            return false;
         }
      }
      return true;
   }
   function setSlectionWrong(__obj)
   {
      Selection.setFocus(__obj.txt);
      Selection.setSelection(__obj.start, __obj.end);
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
      for(var _loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
      {
         _loc3_ += _loc4_.substr(_loc1_, 1);
         if((_loc2_ - (_loc1_ + 1)) % 3 == 0 && _loc1_ + 1 != _loc2_)
         {
            _loc3_ += _loc5_;
         }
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
   function formatMailAdress(__str)
   {
      var _loc4_ = this.noSpacesStr(__str);
      var _loc3_ = this.root.MsgMng.getMsgById("mail_wr_adress");
      var _loc6_ = _loc4_.split(" ");
      if(_loc6_.length > 1)
      {
         this.root.popupMng_mc.openPopup("small", _loc3_, 0);
         return "";
      }
      var _loc5_ = _loc4_.split("@");
      if(_loc5_.length != 2)
      {
         this.root.popupMng_mc.openPopup("small", _loc3_, 0);
         return "";
      }
      if(_loc5_[0].length < 1)
      {
         this.root.popupMng_mc.openPopup("small", _loc3_, 0);
         return "";
      }
      var _loc2_ = _loc5_[1].split(".");
      if(_loc2_.length < 2 || _loc2_.length > 3)
      {
         this.root.popupMng_mc.openPopup("small", _loc3_, 0);
         return "";
      }
      if(_loc2_.length == 2)
      {
         if(_loc2_[0].length < 1 || _loc2_[1].length < 1)
         {
            this.root.popupMng_mc.openPopup("small", _loc3_, 0);
            return "";
         }
      }
      if(_loc2_.length == 3)
      {
         if(_loc2_[0].length < 1 || _loc2_[1].length < 1 || _loc2_[2].length < 1)
         {
            this.root.popupMng_mc.openPopup("small", _loc3_, 0);
            return "";
         }
      }
      return _loc4_;
   }
   function formatMinutesToDays(__n)
   {
      var _loc2_ = "";
      if(__n <= 0)
      {
         return "0 MINUTES";
      }
      var _loc4_ = __n % 60;
      var _loc1_ = Math.floor(__n / 60);
      var _loc3_ = Math.floor(_loc1_ / 24);
      _loc1_ %= 24;
      if(_loc3_ > 0)
      {
         _loc2_ = _loc3_ + (_loc3_ == 1 ? " DAY " : " DAYS ");
      }
      if(_loc1_ > 0)
      {
         _loc2_ += _loc1_ + (_loc1_ == 1 ? " HOUR " : " HOURS ");
      }
      if(_loc4_ > 0)
      {
         _loc2_ += _loc4_ + (_loc4_ == 1 ? " MINUTE " : " MINUTES ");
      }
      return _loc2_;
   }
   function replaceMacros(__text, __aSubstrings)
   {
      var _loc3_ = __text;
      var _loc5_ = __aSubstrings == null ? 0 : __aSubstrings.length;
      for(var _loc1_ = 0; _loc1_ < _loc5_; _loc1_++)
      {
         _loc4_ = "%" + (_loc1_ + 1);
         _loc2_ = _loc3_.indexOf(_loc4_);
         if(_loc2_ >= 0)
         {
            _loc3_ = _loc3_.substr(0, _loc2_) + __aSubstrings[_loc1_] + _loc3_.substr(_loc2_ + _loc4_.length);
         }
      }
      return _loc3_;
   }
}
