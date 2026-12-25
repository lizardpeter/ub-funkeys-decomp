this._parent._parent.mc_sfx.playSound(1);
this.pointer_mc.onEnterFrame = null;
this.pointer_mc.onEnterFrame = function()
{
   this._rotation += 10;
   applyGlowFilter(this);
};
