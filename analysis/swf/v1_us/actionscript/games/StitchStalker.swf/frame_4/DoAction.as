function updatePercent()
{
   loadedBytes = _root.getBytesLoaded();
   totalBytes = _root.getBytesTotal();
   totalKB = int(totalBytes / 1024);
   if(loadedBytes < totalBytes)
   {
      percentageOutput = int(loadedBytes / totalBytes * 100);
      _root.loaderBar._xscale = percentageOutput / 1.425;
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
