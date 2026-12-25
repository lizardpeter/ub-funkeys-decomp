on(releaseOutside,release){
   trace("b1:" + _parent._parent.timer.blnBonus + " b2:" + _parent._parent.pointsIsDone);
   if(!_parent._parent.timer.blnBonus)
   {
      _parent._parent.openShopWindow();
      _parent._parent.pointsIsDone = false;
   }
}
