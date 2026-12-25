class wallball.DoorLight extends MovieClip
{
   var nStartTime;
   var onEnterFrame;
   function DoorLight()
   {
      super();
      this._visible = false;
   }
   function lightOn()
   {
      this._visible = true;
      this.nStartTime = getTimer();
      this.onEnterFrame = this.monitorLight;
   }
   function monitorLight()
   {
      if(getTimer() - this.nStartTime > 250)
      {
         this.lightOff();
      }
   }
   function lightOff()
   {
      this.onEnterFrame = undefined;
      this._visible = false;
   }
}
