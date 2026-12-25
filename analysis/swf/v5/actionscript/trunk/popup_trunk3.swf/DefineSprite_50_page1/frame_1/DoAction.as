var scr = this._parent._parent;
var aLbl = scr.aLabels;
aLbl.gotop = "GO TO TOP";
gotop.onRelease = utils.delegate.DelegateX.create(scr,scr.goTop);
var i = 0;
while(i < 6)
{
   scr.setDefaultFont(this["txt" + i]);
   i++;
}
