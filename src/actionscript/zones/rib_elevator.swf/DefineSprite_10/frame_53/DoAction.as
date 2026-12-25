stop();
if(this._parent.target_str == "playTop")
{
   this._parent.liftMove_sfx.playSound(1);
   this._parent.bitty_mc.walkToNodeAsGhost({x: 83, y: 49});
   this._parent.bitty_mc.addEvent({node: {x: 83, y: 49}, owner: this, method: "play"});
}
else
{
   this.gotoAndStop(25);
}
