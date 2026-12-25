onClipEvent(mouseDown){
   if(_root.PlayGame)
   {
      if(_root.mcPack._currentframe < 3)
      {
         _root.DoubleKill();
         if(_root.sound)
         {
            _root.mySound.start();
         }
         _parent.shoot();
      }
      else if(!_root.sound)
      {
      }
   }
}
