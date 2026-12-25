on(release, releaseOutside){
   _root.Game.bln_pause_game = false;
   _root.timer.startTimer();
   _parent.onBtnOk_click(this);
   _root.clickSound.start();
}
