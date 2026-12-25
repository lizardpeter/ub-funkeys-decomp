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
      var _loc5_ = dtField._width;
      var _loc4_ = dtField._height;
      var _loc1_ = dtField.getTextFormat();
      while(dtField.textHeight > _loc4_ && _loc1_.size > nFontMin)
      {
         _loc1_.size = _loc1_.size - 1;
         dtField.setTextFormat(_loc1_);
      }
      while(dtField.textWidth > _loc5_ && _loc1_.size > nFontMin)
      {
         _loc1_.size = _loc1_.size - 1;
         dtField.setTextFormat(_loc1_);
      }
      if(dtField.realY == undefined)
      {
         dtField.realY = dtField._y;
      }
      dtField._y = dtField.realY + (_loc4_ - dtField.textHeight) / 2;
   }
}
