on(release){
   var crd = {x:123,y:148};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
