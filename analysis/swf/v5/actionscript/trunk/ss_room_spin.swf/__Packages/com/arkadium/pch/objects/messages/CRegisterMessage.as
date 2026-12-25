class com.arkadium.pch.objects.messages.CRegisterMessage extends com.arkadium.pch.core.CBase
{
   var agreeLinkField;
   var agreeTermCB;
   var btnSubmit;
   var dispatchEvent;
   var initInterval;
   var txtConfirm;
   var txtEmail;
   var txtPassword;
   var txtUserName;
   static var CONST_ON_SUBMIT_CLICK = "onSubmitClick";
   function CRegisterMessage()
   {
      super();
      this.txtPassword.password = true;
      this.txtConfirm.password = true;
      this.btnSubmit.onRelease = mx.utils.Delegate.create(this,this.onSubmitClick);
      this.agreeLinkField.html = true;
      this.agreeLinkField.htmlText = "<a>Yes, I would like to receive the \nPCHGames newsletter.</a><a href=\'http://www.pchgames.com/help/privacypolicy.aspx\' target=\'_blank\' color=\'#FF0000\'><u>Privacy Policy</u></a>";
      this.initInterval = setInterval(this,"init",100);
   }
   function getParams()
   {
      var _loc2_ = new Object();
      _loc2_.userName = this.txtUserName.text;
      _loc2_.password = this.txtConfirm.text;
      _loc2_.email = this.txtEmail.text;
      _loc2_.newsletter = !Boolean(this.agreeTermCB.isChecked()) ? 0 : 1;
      return _loc2_;
   }
   function init()
   {
      this.agreeTermCB.setChecked(true);
      this.agreeTermCB.addEventListener(com.arkadium.pch.components.checkBox.CCheckBox.CONST_ON_CHECKED,mx.utils.Delegate.create(this,this.onAgreeTerms));
      clearInterval(this.initInterval);
   }
   function onAgreeTerms()
   {
   }
   function onSubmitClick()
   {
      com.arkadium.pch.managers.CSoundManager.getInstance().playClickSound();
      var _loc2_;
      if(this.txtPassword.text != this.txtConfirm.text)
      {
         this.btnSubmit.enabled = false;
         _loc2_ = com.arkadium.pch.managers.CMessageManager.getInstance().showAlertMessage();
         _loc2_.setMessage("Confirm password is incorrect! \n Please enter valid password.");
         _loc2_.addEventListener(com.arkadium.pch.objects.messages.CAlertMessage.CONST_ON_CLOSE,mx.utils.Delegate.create(this,this.onAlertClose));
         return undefined;
      }
      this.dispatchEvent({type:CONST_ON_SUBMIT_CLICK});
   }
   function onAlertClose()
   {
      this.btnSubmit.enabled = true;
   }
}
