function stopIt()
{
   this.loop_sfx.stopSound();
   mc_robot.gotoAndStop(1);
   mc_robot.mc_electr.gotoAndStop(1);
   mc_robot.mc_head.mc_eye.gotoAndStop(1);
   mc_robot.mc_head.mc_light.gotoAndStop(1);
}
function playIt()
{
   this.loop_sfx.playSound(10000);
   mc_robot.gotoAndPlay(1);
   mc_robot.mc_electr.gotoAndPlay(1);
   mc_robot.mc_head.mc_eye.gotoAndPlay(1);
   mc_robot.mc_head.mc_light.gotoAndPlay(1);
}
stop();
var loop_sfx = this.attachMovie("soundfx_mc", "fteller_electricity_loop_sfx", this.getNextHighestDepth());
this.loop_sfx.init("fteller_electricity_loop");
this._parent._parent.addSFXSound(this.loop_sfx);
stopIt();
