class arkadium.FPSMeter extends MovieClip
{
   function FPSMeter()
   {
      super();
      this._nStartTime = getTimer();
      this._nElapsedFrames = 0;
      this._nCurrentTime = this._nElapsedTime = null;
   }
   function onEnterFrame()
   {
      this._nCurrentTime = getTimer();
      this._nElapsedTime = this._nCurrentTime - this._nStartTime;
      this._nElapsedFrames++;
      if(this._nElapsedTime >= 250)
      {
         this._sdtFrames.text = Math.round(1000 / (this._nElapsedTime / this._nElapsedFrames)).toString();
         this._nStartTime = this._nCurrentTime;
         this._nElapsedFrames = 0;
      }
   }
}
