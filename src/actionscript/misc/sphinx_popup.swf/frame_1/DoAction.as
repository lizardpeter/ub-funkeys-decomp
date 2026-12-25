function onCloseClick()
{
   screen_mc.onCloseClick();
}
stop();
this.showWindow_sfx = this.attachMovie("soundfx_mc", "showWindow_sfx", this.getNextHighestDepth());
this.showWindow_sfx.init("sphinx_show_window");
