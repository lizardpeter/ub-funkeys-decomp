on(press){
   var crd = {x:670,y:275};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
}
