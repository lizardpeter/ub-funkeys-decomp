class com.arkadium.pch.objects.messages.CAlertMessage extends com.arkadium.pch.core.CBase
{
   static var CONST_ON_CLOSE = "onClose";
   function CAlertMessage()
   {
      super();
      this.btnOK.onRelease = mx.utils.Delegate.create(this, this.onOKClick);
   }
   function setMessage(value)
   {
      this.txtMessage.text = value;
   }
   function onOKClick() /*: 3 */
   {
      com.arkadium.pch.managers.CSoundManager.getInstance().playClickSound();
      this.dispatchEvent({type: com.arkadium.pch.objects.messages.CAlertMessage.CONST_ON_CLOSE});
      this.removeMovieClip();
   }
}
