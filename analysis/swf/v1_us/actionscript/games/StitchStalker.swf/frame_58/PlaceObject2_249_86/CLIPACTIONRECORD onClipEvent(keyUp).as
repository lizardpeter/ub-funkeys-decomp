onClipEvent(keyUp){
   if(_parent.blnGameOn)
   {
      MC_Car.goCar.goAgain.gotoAndStop(1);
      _parent.ImDown = false;
      if(Key.getCode() == 38 || Key.getCode() == 40)
      {
         this.MC_Car.gotoAndStop("off");
      }
      if(Key.getCode() == 32)
      {
         powerUsing = false;
         this.MC_Car.gotoAndStop("off");
      }
   }
}
