on(release){
   var crd = {x:-10,y:55};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
