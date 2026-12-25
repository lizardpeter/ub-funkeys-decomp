var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var scr = this._parent._parent;
var aLbl = scr.aLabels;
aLbl.btn1 = "LOOT INFORMATION";
aLbl.btn2 = "GAMEPLAY INFORMATION";
aLbl.btn3 = "INFORMATION FOR PARENTS";
aLbl.btn4 = "PLAY ANIMATED HELP DEMO";
this.btn1.onRelease = utils.delegate.DelegateX.create(scr, scr.openPage, "page1");
this.btn2.onRelease = utils.delegate.DelegateX.create(scr, scr.openPage, "page2");
this.btn3.onRelease = utils.delegate.DelegateX.create(scr, scr.openPage, "page3");
if(this._parent._parent._parent._parent.code_mc._mcPopup.type == "wizard_lab")
{
   this.btn4.onRelease = utils.delegate.DelegateX.create(root_mc.popupMng_mc, root_mc.popupMng_mc.openSmartPopup, "wizard_help");
}
else
{
   this.btn4.onRelease = utils.delegate.DelegateX.create(root_mc.popupMng_mc, root_mc.popupMng_mc.openSmartPopup, "trunk_help");
}
