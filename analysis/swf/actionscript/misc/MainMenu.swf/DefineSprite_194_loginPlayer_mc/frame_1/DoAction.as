function onSelectUser()
{
   var _loc2_ = login_cb.selectedItem;
   var _loc1_ = _loc2_.data.savepassword;
   savepassword_cbx.selected = _loc1_;
   password_txt.text = _loc1_ != 1 ? "" : _loc2_.data.password;
}
function onChbClick()
{
   this._parent.playClickSFX();
}
this.login_cb.setStyle("color",26265);
this.login_cb.dataProvider = this._parent.root.users_array;
this.login_cb.text_mc.border_mc._alpha = 0;
this.login_cb.border_mc._alpha = 0;
this.savepassword_cbx.setStyle("color",16777215);
this.savepassword_cbx.setStyle("fontSize",12);
back_btn.useHandCursor = false;
savepassword_cbx.addEventListener("click",mx.utils.Delegate.create(this,onChbClick));
