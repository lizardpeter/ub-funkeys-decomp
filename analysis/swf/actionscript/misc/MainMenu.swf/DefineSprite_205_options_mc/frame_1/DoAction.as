function onChbClick()
{
   this._parent.playClickSFX();
}
autoupdate_cbx.setStyle("color",16777215);
fullscreen_cbx.setStyle("color",16777215);
back_btn.useHandCursor = false;
this.promocode_txt.restrict = "A-Z0-9 \\-";
var update = Boolean(Number(utils.storages.CStaticStorage.getData("OPTIONS_CHECKUPDATE")));
this.autoupdate_cbx.selected = update;
this.autoupdate_off_cbx.selected = !update;
var fullscreen = Boolean(Number(utils.storages.CStaticStorage.getData("OPTIONS_FULLSCREEN")));
this.fullscreen_cbx.selected = fullscreen;
this.fullscreen_off_cbx.selected = !fullscreen;
autoupdate_cbx.addEventListener("click",mx.utils.Delegate.create(this,onChbClick));
autoupdate_off_cbx.addEventListener("click",mx.utils.Delegate.create(this,onChbClick));
fullscreen_cbx.addEventListener("click",mx.utils.Delegate.create(this,onChbClick));
fullscreen_off_cbx.addEventListener("click",mx.utils.Delegate.create(this,onChbClick));
