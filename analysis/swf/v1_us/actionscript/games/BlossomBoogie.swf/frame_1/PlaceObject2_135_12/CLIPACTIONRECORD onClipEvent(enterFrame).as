onClipEvent(enterFrame){
   if(_global.myFlowerGame.endURL != undefined && !_global.myFlowerGame.blnLoad)
   {
      _global.myFlowerGame.loadEnd();
   }
}
