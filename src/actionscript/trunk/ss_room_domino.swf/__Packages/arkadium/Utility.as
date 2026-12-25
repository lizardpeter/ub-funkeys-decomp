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
}
