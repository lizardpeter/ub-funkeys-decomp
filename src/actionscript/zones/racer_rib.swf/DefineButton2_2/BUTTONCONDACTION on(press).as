on(press){
   var crd = {x:85,y:255};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
