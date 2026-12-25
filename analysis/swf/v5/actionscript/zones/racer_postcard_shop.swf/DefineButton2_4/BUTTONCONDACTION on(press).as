on(press){
   var crd = {x:245,y:215};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
