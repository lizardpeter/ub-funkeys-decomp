class com.arkadium.pch.managers.CMessageManager
{
   function CMessageManager()
   {
   }
   static function getInstance()
   {
      if(com.arkadium.pch.managers.CMessageManager.instance == null)
      {
         com.arkadium.pch.managers.CMessageManager.instance = new com.arkadium.pch.managers.CMessageManager();
      }
      return com.arkadium.pch.managers.CMessageManager.instance;
   }
   function showSpinAgainMessage()
   {
      var _loc2_ = com.arkadium.pch.managers.CControlsManager.getOwner().getNextHighestDepth();
      var _loc3_ = <com.arkadium.pch.objects.messages.CSpinAgainMessage>(com.arkadium.pch.managers.CControlsManager.getOwner().attachMovie("mcSpinMessage", "mcSpinMessage" + _loc2_, _loc2_));
      this.centerPopUp(_loc3_);
      return _loc3_;
   }
   function showSuccessMessage()
   {
      var _loc2_ = com.arkadium.pch.managers.CControlsManager.getOwner().getNextHighestDepth();
      var _loc3_ = <com.arkadium.pch.objects.messages.CSuccessMessage>(com.arkadium.pch.managers.CControlsManager.getOwner().attachMovie("mcSuccessMessage", "mcSuccessMessage" + _loc2_, _loc2_));
      this.centerPopUp(_loc3_);
      return _loc3_;
   }
   function showRegisterMessage()
   {
      var _loc2_ = com.arkadium.pch.managers.CControlsManager.getOwner().getNextHighestDepth();
      var _loc3_ = <com.arkadium.pch.objects.messages.CRegisterMessage>(com.arkadium.pch.managers.CControlsManager.getOwner().attachMovie("mcRegisterMessage", "mcRegisterMessage" + _loc2_, _loc2_));
      this.centerPopUp(_loc3_);
      return _loc3_;
   }
   function showAlertMessage()
   {
      var _loc2_ = com.arkadium.pch.managers.CControlsManager.getOwner().getNextHighestDepth();
      var _loc3_ = <com.arkadium.pch.objects.messages.CAlertMessage>(com.arkadium.pch.managers.CControlsManager.getOwner().attachMovie("mcAlertMessage", "mcAlertMessage" + _loc2_, _loc2_));
      this.centerPopUp(_loc3_);
      return _loc3_;
   }
   function centerPopUp(target)
   {
      target._x = Stage.width / 2;
      target._y = Stage.height / 2;
   }
}
