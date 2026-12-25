onClipEvent(enterFrame){
   numTotal = _global.mySkeetShoot.getBytesTotal();
   numLoaded = _global.mySkeetShoot.getBytesLoaded();
   numPercent = Math.floor(numLoaded * 100 / numTotal);
   if(numPercent < 10)
   {
      strL = "0" + numPercent;
   }
   else
   {
      strL = numPercent;
   }
   _global.mySkeetShoot.strLoaded = strL + "%";
   if(numPercent >= 99)
   {
      this.removeMovieClip();
      _global.mySkeetShoot.play();
   }
}
