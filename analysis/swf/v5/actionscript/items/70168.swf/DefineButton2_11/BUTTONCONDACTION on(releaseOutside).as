on(releaseOutside){
   if(_bAnimation == false)
   {
      _bAnimation = true;
      _root._bFlag = true;
      nn = Math.round(Math.random() * 2);
      gotoAndStop("downy" + nn);
      playSounds(nn);
   }
}
