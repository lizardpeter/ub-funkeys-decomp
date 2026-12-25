on(release){
   this.target_str = "playTop";
   var crd = {x:120,y:200};
   this.localToGlobal(crd);
   this._parent._parent.clickOnObject(this._parent,crd);
   this.setTmpFocus();
}
