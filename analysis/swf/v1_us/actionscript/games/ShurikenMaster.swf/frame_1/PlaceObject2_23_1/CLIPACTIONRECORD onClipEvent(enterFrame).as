onClipEvent(enterFrame){
   numTotal = _global.myDarts.getBytesTotal();
   numLoaded = _global.myDarts.getBytesLoaded();
   numPercent = Math.floor(numLoaded * 100 / numTotal);
   if(numPercent < 10)
   {
      strL = "0" + numPercent;
   }
   else
   {
      strL = numPercent;
   }
   _global.myDarts.strLoaded = strL + "%";
   if(numPercent >= 99)
   {
      _global.myDarts.gotoAndStop("select");
   }
}
