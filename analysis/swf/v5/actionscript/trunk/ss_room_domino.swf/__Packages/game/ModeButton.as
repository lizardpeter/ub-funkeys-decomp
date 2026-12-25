class game.ModeButton extends MovieClip
{
   var m_bCurrentMode;
   var m_nMode;
   var m_nModeType;
   function ModeButton()
   {
      super();
      this.stop();
      this.m_bCurrentMode = false;
      this.m_nModeType = null;
   }
   function onInitialize(nMode, nModeType, bCurrentMode)
   {
      this.m_nMode = nMode;
      this.m_nModeType = nModeType;
      if(bCurrentMode)
      {
         this.makeCurrentMode();
      }
   }
   function makeCurrentMode()
   {
      this.m_bCurrentMode = true;
      this.gotoAndStop(3);
   }
   function onReset()
   {
      this.m_bCurrentMode = false;
      this.gotoAndStop(1);
   }
   function onRollOver()
   {
      this._parent.modeButtonRollOver(this.m_nMode,this.m_nModeType);
      if(!this.m_bCurrentMode)
      {
         this.gotoAndStop(2);
      }
   }
   function onRollOut()
   {
      this._parent.modeButtonRollOut();
      if(!this.m_bCurrentMode)
      {
         this.gotoAndStop(1);
      }
   }
   function onDragOut()
   {
      if(!this.m_bCurrentMode)
      {
         this.gotoAndStop(1);
      }
   }
   function onPress()
   {
      if(!this.m_bCurrentMode)
      {
         this._parent.modeButtonResponse(this.m_nMode,this.m_nModeType,this);
         this.makeCurrentMode();
      }
   }
}
