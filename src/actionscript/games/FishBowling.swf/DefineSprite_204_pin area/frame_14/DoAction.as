if(_parent.arrFalling[10] == 0)
{
   trace("4 level swept");
   var fObj = eval("_parent.10");
   if(random(2) == 1)
   {
      fObj._xscale *= -1;
   }
   fObj.gotoAndPlay("forwardT");
   _parent.loud(10, false, "knock5", 28);
   fObj.setMask(eval("_parent.maskHole10"));
}
if(wx)
{
   _parent.loud(i, false, "knock5", 14);
}
