function playElevator()
{
   this.funkey_mc.setVisible(true);
   this.play();
   this._parent.doorTopS_mc.play();
}
stop();
if(this._parent.target_str == "playTop")
{
   this._parent.bitty_mc.setGuided(false);
   this._parent.bitty_mc.walkToNodeAsGhost({x: 63, y: 29});
   this._parent.bitty_mc.addEvent({node: {x: 63, y: 29}, owner: this, method: "playElevator"});
}
