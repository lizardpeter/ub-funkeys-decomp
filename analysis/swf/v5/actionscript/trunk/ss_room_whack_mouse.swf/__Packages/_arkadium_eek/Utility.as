class _arkadium_eek.Utility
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
}
