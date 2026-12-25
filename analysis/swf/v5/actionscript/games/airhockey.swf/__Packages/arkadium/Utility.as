class arkadium.Utility
{
   function Utility()
   {
   }
   static function getRandom(nLow, nHigh)
   {
      return Math.floor(Math.random() * (nHigh + 1 - nLow) + nLow);
   }
   static function updateLoopingIndex(bForward, nCurrentPos, nMaxPos)
   {
      if(nCurrentPos == undefined || nMaxPos == undefined)
      {
         return null;
      }
      if(bForward)
      {
         if((nCurrentPos = nCurrentPos + 1) >= nMaxPos)
         {
            return 0;
         }
      }
      else if((nCurrentPos = nCurrentPos - 1) < 0)
      {
         return nMaxPos - 1;
      }
      return nCurrentPos;
   }
   function resizeThisTextField(dtField, nXMax, nYMax, nFontMin)
   {
      var _loc1_ = dtField.getTextFormat();
      while(dtField.textHeight > nYMax && _loc1_.size > nFontMin)
      {
         _loc1_.size = _loc1_.size - 1;
         dtField.setTextFormat(_loc1_);
      }
   }
   static function getRandomIndexArray(nLength)
   {
      var _loc4_ = new Array(nLength);
      var _loc2_ = new Array(nLength);
      var _loc1_ = 0;
      while(_loc1_ < nLength)
      {
         _loc2_[_loc1_] = _loc1_;
         _loc1_ = _loc1_ + 1;
      }
      _loc1_ = 0;
      while(_loc1_ < nLength)
      {
         _loc4_[_loc1_] = _loc2_.splice(getRandom(0,_loc2_.length - 1),1)[0];
         _loc1_ = _loc1_ + 1;
      }
      false;
      return _loc4_;
   }
   static function checkWhite(sString)
   {
      var _loc1_ = 0;
      while(_loc1_ < sString.length)
      {
         if(sString.charCodeAt(_loc1_) <= 32)
         {
            return true;
         }
         _loc1_ = _loc1_ + 1;
      }
      return false;
   }
   static function isEmailAddressValid(sEmailAddress)
   {
      var _loc1_;
      var _loc2_;
      if(!checkWhite(sEmailAddress))
      {
         _loc1_ = sEmailAddress.split("@");
         if(_loc1_[0] && _loc1_[1])
         {
            _loc2_ = _loc1_[1].split(".");
            if(_loc2_[0] && _loc2_[1])
            {
               return true;
            }
         }
      }
      return false;
   }
}
