class com.arkadium.pch.objects.messages.CSuccessMessage extends com.arkadium.pch.core.CBase
{
   static var CONST_ON_CONTINUE = "onContinueDialog";
   function CSuccessMessage()
   {
      super();
      this.btnContinue.onRelease = mx.utils.Delegate.create(this, this.onContinueRelease);
   }
   function onContinueRelease() /*: 4 */
   {
      com.arkadium.pch.managers.CSoundManager.getInstance().playClickSound();
      this.dispatchEvent({type: com.arkadium.pch.objects.messages.CSuccessMessage.CONST_ON_CONTINUE, target: this});
   }
}
