on(keyPress "<Space>"){
   if(_root.mcPack._currentframe == 3)
   {
      _root.mcPack.gotoAndStop(1);
      if(_root.sound)
      {
         _root.ReloadSound.start();
      }
   }
}
