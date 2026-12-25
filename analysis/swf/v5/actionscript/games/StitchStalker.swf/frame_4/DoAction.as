function updatePercent()
{
   var _loc1_ = _root;
   loadedBytes = _loc1_.getBytesLoaded();
   totalBytes = _loc1_.getBytesTotal();
   totalKB = int(totalBytes / 1024);
   if(loadedBytes < totalBytes)
   {
      percentageOutput = int(loadedBytes / totalBytes * 100);
      _loc1_.loaderBar._xscale = percentageOutput / 1.425;
      percentageOutput += "% of " + totalKB + "KB loaded.";
      gotoAndStop("preload_loop");
      play();
   }
   else
   {
      gotoAndStop("loadComplete");
      play();
   }
}
