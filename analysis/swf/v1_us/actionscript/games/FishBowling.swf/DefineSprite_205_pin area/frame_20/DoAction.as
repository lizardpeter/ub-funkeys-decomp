i = 5;
while(i <= 7)
{
   var fObj = eval("_parent." + i);
   if(_parent.arrFalling[i] == 0)
   {
      trace("2 level swept");
      fObj.gotoAndPlay("forwardWeak");
      if(random(2) == 1)
      {
         fObj._xscale *= -1;
      }
      fObj.setMask(eval("_parent.maskHole" + i));
      _parent.loud(i,false,"knock6",28);
   }
   i++;
}
i = 1;
while(i <= 10)
{
   eval("_parent." + i).swapDepths(80 + i);
   i++;
}
