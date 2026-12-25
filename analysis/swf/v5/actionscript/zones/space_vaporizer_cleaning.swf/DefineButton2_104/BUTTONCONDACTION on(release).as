on(release){
   var crd = {x:147,y:320};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd,"right_up");
}
