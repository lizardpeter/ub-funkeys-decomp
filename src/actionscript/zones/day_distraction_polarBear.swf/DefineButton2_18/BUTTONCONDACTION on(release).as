on(release){
   var crd = {x:-30,y:157};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"right_up");
}
