stop();
if(this._parent.target_str == "playBottom")
{
   this._parent.liftMove_sfx.playSound(1);
   this._parent.bitty_mc.walkToNodeAsGhost({x: 63, y: 29});
   this._parent.bitty_mc.addEvent({node: {x: 63, y: 29}, owner: this, method: "play"});
}
else
{
   this.gotoAndStop(25);
}
