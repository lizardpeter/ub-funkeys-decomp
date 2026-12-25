on(release){
   var crd = {x:-29,y:142};
   this._parent.localToGlobal(crd);
   this._parent._parent._parent.clickOnObject(this._parent._parent,crd);
}
