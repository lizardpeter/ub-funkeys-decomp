on(release){
   if(_root.gameInPause || _root.bln_gameIsOver)
   {
      return undefined;
   }
   trace("hitbtn");
   fEnterWord();
}
