onClipEvent(enterFrame){
   numTotal = Math.floor(_parent.getBytesTotal());
   numLoaded = Math.floor(_parent.getBytesLoaded());
   numPercent = Math.floor(numLoaded * 100 / numTotal);
   this.bar._x = numPercent - 50;
   if(numPercent > 99)
   {
      _parent.play();
   }
}
