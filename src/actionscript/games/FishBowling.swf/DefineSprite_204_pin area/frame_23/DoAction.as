for(i = 1; i <= 4; i++)
{
   var fObj = eval("_parent." + i);
   if(_parent.arrFalling[i] == 0)
   {
      trace("1 level swept");
      fObj.gotoAndPlay("forwardWeak");
      if(random(2) == 1)
      {
         fObj._xscale *= -1;
      }
      fObj.setMask(eval("_parent.maskHole" + i));
      _parent.loud(i, false, "knock6", 28);
   }
}
