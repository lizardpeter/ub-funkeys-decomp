on(release){
   this._parent.playClickSFX();
   var objUser = login_cb.selectedItem;
   var name = objUser.data.name;
   var password = password_txt.text;
   var savepassword = savepassword_cbx.selected;
   if(name == "")
   {
      this._parent.showAlert("mm_l_name",5);
   }
   else if(this._parent.checkLogin({name:name,pwd:password,save:Boolean(savepassword)}) == true)
   {
      this.removeMovieClip();
   }
   else
   {
      this._parent.showHitAnswer(name);
   }
}
