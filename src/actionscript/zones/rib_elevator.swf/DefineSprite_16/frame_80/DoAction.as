function playDoor()
{
   this.play();
}
stop();
if(this._parent.target_str == "playBottom")
{
   this._parent.bitty_mc.rotate("stop");
   this._parent.doorTop_mc.funkey_mc.setVisible(false);
   this._parent.bitty_mc.walkToNodeAsGhost({x: 64, y: 31});
   this._parent.bitty_mc.addEvent({node: {x: 64, y: 31}, owner: this, method: "playDoor"});
}
