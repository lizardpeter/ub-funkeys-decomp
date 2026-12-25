function playDoor()
{
   this.play();
}
stop();
if(this._parent.target_str == "playTop")
{
   this._parent.bitty_mc.rotate("stop");
   this._parent.doorBot_mc.funkey_mc.setVisible(false);
   this._parent.bitty_mc.walkToNodeAsGhost({x: 84, y: 51});
   this._parent.bitty_mc.addEvent({node: {x: 84, y: 51}, owner: this, method: "playDoor"});
}
