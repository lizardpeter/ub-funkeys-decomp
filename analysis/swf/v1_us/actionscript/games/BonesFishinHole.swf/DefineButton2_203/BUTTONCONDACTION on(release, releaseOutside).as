on(release, releaseOutside){
   trace("b1:" + _parent.timer.blnBonus + " b2:" + _parent.pointsIsDone);
   if(!_parent.timer.blnBonus)
   {
      _parent.openShopWindow();
      _parent.pointsIsDone = false;
   }
}
