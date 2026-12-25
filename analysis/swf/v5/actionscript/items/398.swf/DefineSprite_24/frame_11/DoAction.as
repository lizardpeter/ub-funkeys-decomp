this._parent._parent.mc_sfx.playSound(1);
var rndValue = random(15) + 30;
this.pointer_mc.onEnterFrame = function()
{
   this._rotation += rndValue;
   applyGlowFilter(this);
};
