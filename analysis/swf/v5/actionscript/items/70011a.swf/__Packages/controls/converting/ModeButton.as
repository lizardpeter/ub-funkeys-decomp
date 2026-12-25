class controls.converting.ModeButton extends MovieClip
{
   var m_bCurrentMode;
   var m_mcItem;
   var m_nKey;
   function ModeButton()
   {
      super();
      this.stop();
      this.m_bCurrentMode = false;
      this.m_mcItem = this._parent._parent;
   }
   function onInitialize(key)
   {
      this.m_nKey = key;
   }
   function makeCurrentMode()
   {
      this.m_bCurrentMode = true;
      this.gotoAndStop(3);
      this.m_mcItem.clickOnKey(this.m_nKey);
   }
   function onReset()
   {
      this.m_bCurrentMode = false;
      this.gotoAndStop(1);
   }
   function onRollOver()
   {
      if(!this.m_bCurrentMode)
      {
         this.gotoAndStop(2);
      }
   }
   function onRollOut()
   {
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
         this.gotoAndStop(3);
         this.m_mcItem.clickOnKey(this.m_nKey);
      }
   }
   function onRelease()
   {
      if(!this.m_bCurrentMode)
      {
         this.gotoAndStop(2);
      }
   }
   function onReleaseOutside()
   {
      if(!this.m_bCurrentMode)
      {
         this.onReset();
      }
   }
   function getState()
   {
      return this.m_bCurrentMode;
   }
   function stepOn()
   {
      this.makeCurrentMode();
   }
   function stepOut()
   {
      this.onReset();
   }
}
