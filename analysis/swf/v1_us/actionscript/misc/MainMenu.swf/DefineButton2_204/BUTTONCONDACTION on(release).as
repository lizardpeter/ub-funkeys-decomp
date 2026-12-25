on(release){
   this._parent.playClickSFX();
   this._parent.updateOptions(Number(this.autoupdate_cbx.selected),Number(this.fullscreen_cbx.selected),this.promocode_txt.text);
   Selection.setFocus(focus_txt);
}
