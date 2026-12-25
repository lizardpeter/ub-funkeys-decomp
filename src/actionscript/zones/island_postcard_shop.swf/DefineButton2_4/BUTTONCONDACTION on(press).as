on(press){
   var crd = {x:217,y:272};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
