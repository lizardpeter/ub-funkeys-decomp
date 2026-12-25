if(_parent.arrFalling[9] == 0)
{
   var fObj = eval("_parent.9");
   trace("3 level swept");
   if(random(2) == 1)
   {
      fObj._xscale *= -1;
   }
   fObj.gotoAndPlay("forwardT");
   fObj.setMask(eval("_parent.maskHole9"));
   _parent.loud(9, false, "knock5", 27);
}
if(_parent.arrFalling[8] == 0)
{
   trace("3 level swept");
   var fObj = eval("_parent.8");
   if(random(2) == 1)
   {
      fObj._xscale *= -1;
   }
   fObj.gotoAndPlay("forwardT");
   fObj.setMask(eval("_parent.maskHole8"));
   _parent.loud(8, false, "knock5", 27);
}
if(wx2)
{
   _parent.loud(i, false, "knock6", 15);
}
