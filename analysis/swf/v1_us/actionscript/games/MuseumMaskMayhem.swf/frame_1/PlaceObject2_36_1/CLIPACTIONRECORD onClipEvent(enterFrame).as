onClipEvent(enterFrame){
   numTotal = _global.myRevengeGame.getBytesTotal();
   numLoaded = _global.myRevengeGame.getBytesLoaded();
   numPercent = Math.floor(numLoaded * 100 / numTotal);
   if(numPercent < 10)
   {
      strL = "0" + numPercent;
   }
   else
   {
      strL = numPercent;
   }
   _global.myRevengeGame.strLoaded = strL + "%";
   if(numPercent >= 99)
   {
      _global.myRevengeGame.play();
   }
}
