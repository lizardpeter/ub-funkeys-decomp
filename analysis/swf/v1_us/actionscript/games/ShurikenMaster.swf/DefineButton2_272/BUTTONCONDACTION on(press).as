on(press){
   trace(_global.myDarts.blnPlay + "  " + pressed + "  " + _global.myDarts.numPress);
   if(!_global.myDarts.blnPlay)
   {
      return undefined;
   }
   if(pressed)
   {
      return undefined;
   }
   switch(_global.myDarts.numPress)
   {
      case undefined:
         _global.myDarts.numPress = 1;
         _global.myDarts.getReady();
         break;
      case 0:
         if(_global.myDarts.checkSmallDarts())
         {
            return undefined;
         }
         _global.myDarts.numPress++;
         _global.myDarts.getReady();
         break;
      case 1:
         _global.myDarts.numPress++;
         _global.myDarts.moveByCircle();
         break;
      case 2:
         _global.myDarts.numPress++;
         _global.myDarts.moveByLine();
         break;
      case 3:
         _global.myDarts.numPress++;
         _global.myDarts.startPower();
         break;
      case 4:
         _global.myDarts.numPress = 0;
         _global.myDarts.playDart();
   }
   pressed = true;
}
