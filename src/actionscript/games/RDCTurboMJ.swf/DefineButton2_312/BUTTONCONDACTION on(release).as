on(release){
   if(_currentframe > 1)
   {
      gotoAndStop("off");
      _parent.setAnimation(false);
   }
   else
   {
      gotoAndStop("on");
      _parent.setAnimation(true);
   }
}
