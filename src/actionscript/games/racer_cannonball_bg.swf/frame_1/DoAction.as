function stopIt()
{
   this.Poker_Machines_sfx.stopSound();
}
function playIt()
{
   this.Poker_Machines_sfx.playSound(10000);
}
var Poker_Machines_sfx = this.attachMovie("soundfx_mc", "Poker_Machines_sfx", this.getNextHighestDepth());
this.Poker_Machines_sfx.init("Poker_Machines", false);
this._parent._parent.addSFXSound(this.Poker_Machines_sfx);
stopIt();
