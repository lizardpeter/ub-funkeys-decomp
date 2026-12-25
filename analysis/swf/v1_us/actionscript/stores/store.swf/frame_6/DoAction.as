function initialized()
{
   this._parent.ready();
   setTimeout(this,"gotoAndStop",1000,"ready");
}
function showPopup(__msg, __timeout, __btn_visible)
{
   var _loc2_ = __btn_visible != undefined ? __btn_visible : false;
   this.popup_mc.back_btn._visible = _loc2_;
   this.popup_mc.yes_btn._visible = _loc2_;
   this.popup_mc.no_btn._visible = _loc2_;
   this.popup_mc.msg_txt.text = __msg;
   clearTimeout(nPopupTimeout);
   if(__timeout != undefined && __timeout > 0)
   {
      nPopupTimeout = setTimeout(this,"hidePopup",__timeout);
   }
   this.popup_mc._visible = true;
}
function hidePopup(Void)
{
   this.popup_mc._visible = false;
}
function clickOnBuyYes(Void)
{
   this.store_mc.click_sfx.playSound(1);
   this.store_mc.purchase_sfx.playSound(1);
   this.store_mc.root.User.changeBalance(- this.store_mc.selectedItem.item.cost);
   this.store_mc.root.User.buyItem(this.store_mc.selectedItem.item.id,1);
   this.hidePopup();
}
function clickOnBuyNo()
{
   this.store_mc.click_sfx.playSound(1);
   this.hidePopup();
}
var nPopupTimeout = 0;
stop();
if(this.xmlData == undefined || this.xmlData.toString().length == 0)
{
   this.onEnterFrame = function()
   {
      if(this.xmlData != undefined && this.xmlData.toString().length > 0)
      {
         this.store_mc.setData(this.xmlData);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.store_mc.setData(this.xmlData);
}
