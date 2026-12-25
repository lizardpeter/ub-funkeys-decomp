function playElevator()
{
   this._parent.lift_sfx.playSound(1);
   this.funkey_mc.setVisible(true);
   this.play();
   this._parent.doorBotS_mc.play();
}
stop();
if(this._parent.target_str == "playBottom")
{
   this._parent.bitty_mc.setGuided(false);
   this._parent.bitty_mc.walkToNodeAsGhost({x: 83, y: 49});
   this._parent.bitty_mc.addEvent({node: {x: 83, y: 49}, owner: this, method: "playElevator"});
}
