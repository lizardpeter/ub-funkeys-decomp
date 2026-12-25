stop();
for(var i in _root)
{
   if(typeof _root[i] == "movieclip" && _root[i] != this)
   {
      CLogger.trace("SOCCER :: END FRAME _root[" + i + "] = " + _root[i]);
      if(_root[i] != "" && _root[i] != undefined)
      {
         _root[i].removeMovieClip();
      }
   }
}
