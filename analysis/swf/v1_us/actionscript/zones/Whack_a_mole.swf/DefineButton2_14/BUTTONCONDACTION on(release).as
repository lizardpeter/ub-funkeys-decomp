on(release){
   var crd = {x:0,y:250};
   this._parent.localToGlobal(crd);
   this._parent._parent._parent.clickOnObject(this._parent._parent,crd);
}
