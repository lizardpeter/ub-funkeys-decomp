on(press){
   var crd = {x:80,y:5};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
