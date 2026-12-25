var scr = this._parent._parent;
var aLbl = scr.aLabels;
aLbl.gotop = "GO TO TOP";
gotop.onRelease = utils.delegate.DelegateX.create(scr, scr.goTop);
for(var i = 0; i < 6; i++)
{
   scr.setDefaultFont(this["txt" + i]);
}
