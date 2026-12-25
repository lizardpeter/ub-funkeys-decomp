on(release){
   var crd = {x:190,y:320};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
