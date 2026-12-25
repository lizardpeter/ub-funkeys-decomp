on(release){
   if(_root.gameInPause || _root.bln_gameIsOver)
   {
      return undefined;
   }
   _root.shufflePressed = true;
   fNextRound();
   snd_skip.start();
}
