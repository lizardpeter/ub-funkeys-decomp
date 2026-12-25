back_btn.useHandCursor = false;
close_btn._visible = false;
close_btn.onRelease = function()
{
   this._parent.container_mc.onCloseClick();
};
