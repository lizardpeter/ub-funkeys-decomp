var scr = this._parent._parent;
var aLbl = scr.aLabels;
aLbl.back1 = "BACK";
aLbl.back2 = "BACK";
this.back1.onRelease = utils.delegate.DelegateX.create(scr, scr.openPage, "contents");
this.back2.onRelease = utils.delegate.DelegateX.create(scr, scr.openPage, "contents");
scr.setDefaultFont(this._txt);
