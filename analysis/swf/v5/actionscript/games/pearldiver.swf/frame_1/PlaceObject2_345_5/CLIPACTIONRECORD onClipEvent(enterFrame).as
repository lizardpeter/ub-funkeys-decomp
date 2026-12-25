onClipEvent(enterFrame){
   numTotal = _parent.getBytesTotal();
   numLoaded = _parent.getBytesLoaded();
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
   _parent.strLoaded = strL + "%";
   if(numPercent >= 99)
   {
      _parent.gotoAndPlay("introFrame");
   }
}
