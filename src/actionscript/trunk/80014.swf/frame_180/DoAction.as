stop();
this._parent.owner.root.popupMng_mc.closeBlock();
var theFunction = this._parent.oJammer.owner[this._parent.oJammer.method];
theFunction.apply(this._parent.oJammer.owner, this._parent.oJammer.args);
