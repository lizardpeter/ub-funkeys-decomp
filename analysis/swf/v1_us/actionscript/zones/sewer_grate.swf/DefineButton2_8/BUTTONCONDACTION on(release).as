on(release){
   var crd = {x:-40,y:30};
   this._parent.localToGlobal(crd);
   this._parent._parent._parent.clickOnObject(this._parent._parent,crd);
}
