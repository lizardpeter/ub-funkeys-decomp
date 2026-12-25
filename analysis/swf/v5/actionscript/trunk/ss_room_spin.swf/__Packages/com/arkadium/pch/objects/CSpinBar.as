class com.arkadium.pch.objects.CSpinBar extends com.arkadium.pch.core.CBase
{
   var btnSpin;
   var dispatchEvent;
   var pulse;
   static var CONST_ON_SPIN_BUTTON_CLICK = "onSpinClick";
   function CSpinBar()
   {
      super();
      this.btnSpin.onRollOver = mx.utils.Delegate.create(this,this.onSpinRollOver);
      this.btnSpin.onPress = mx.utils.Delegate.create(this,this.onSpinPress);
      this.btnSpin.onRelease = mx.utils.Delegate.create(this,this.onSpinRelease);
      this.btnSpin.onReleaseOutside = mx.utils.Delegate.create(this,this.onSpinReleaseOutside);
   }
   function onSpinRollOver()
   {
      com.arkadium.pch.managers.CSoundManager.getInstance().playSpinRollOverSound();
   }
   function onSpinPress()
   {
      this.pulse._visible = false;
   }
   function onSpinReleaseOutside()
   {
      this.pulse._visible = true;
   }
   function onSpinRelease()
   {
      com.arkadium.pch.managers.CSoundManager.getInstance().playSpickClickSound();
      this.dispatchEvent({type:CONST_ON_SPIN_BUTTON_CLICK});
   }
   function setEnabled(value)
   {
      this.btnSpin.enabled = value;
   }
}
