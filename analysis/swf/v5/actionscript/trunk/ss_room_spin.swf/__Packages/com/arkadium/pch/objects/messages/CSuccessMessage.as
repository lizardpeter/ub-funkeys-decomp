class com.arkadium.pch.objects.messages.CSuccessMessage extends com.arkadium.pch.core.CBase
{
   var btnContinue;
   var dispatchEvent;
   static var CONST_ON_CONTINUE = "onContinueDialog";
   function CSuccessMessage()
   {
      super();
      this.btnContinue.onRelease = mx.utils.Delegate.create(this,this.onContinueRelease);
   }
   function onContinueRelease()
   {
      com.arkadium.pch.managers.CSoundManager.getInstance().playClickSound();
      this.dispatchEvent({type:CONST_ON_CONTINUE,target:this});
   }
}
