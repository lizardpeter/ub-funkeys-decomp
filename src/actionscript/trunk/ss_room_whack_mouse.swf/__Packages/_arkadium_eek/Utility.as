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
         if(++nCurrentPos >= nMaxPos)
         {
            return 0;
         }
      }
      else if(--nCurrentPos < 0)
      {
         return nMaxPos - 1;
      }
      return nCurrentPos;
   }
   function resizeThisTextField(dtField, nXMax, nYMax, nFontMin) /*: 5 2 0 4 3 */
   {
      var _loc1_ = dtField.getTextFormat();
      while(dtField.textHeight > nYMax && _loc1_.size > nFontMin)
      {
         _loc1_.size--;
         dtField.setTextFormat(_loc1_);
      }
   }
}
