on(keyPress "p"){
   if(_root.holdEnd)
   {
      _root.mcPause.play();
      _root.PlayGame = false;
      _root.PlayGame2 = false;
   }
}
