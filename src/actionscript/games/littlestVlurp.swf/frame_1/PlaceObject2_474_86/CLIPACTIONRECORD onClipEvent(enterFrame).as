onClipEvent(enterFrame){
   numTotal = _root.getBytesTotal();
   numLoaded = _root.getBytesLoaded();
   numPercent = Math.floor(numLoaded * 100 / numTotal);
   this.gotoAndStop(numPercent);
   if(numPercent < 10)
   {
      strL = "0" + numPercent;
   }
   else
   {
      strL = numPercent;
   }
   _root.strLoaded = strL + "%";
   if(numPercent >= 99)
   {
      _root.gotoAndPlay("introFrame");
   }
}
