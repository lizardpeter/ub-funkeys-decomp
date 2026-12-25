function SetInterval(funct, time) /*: 4 3 2 */
{
   this.st = false;
   this.f = funct;
   this.t = time;
   this.last = new Date().getTime();
   this.gotoAndPlay(2);
}
function ClearInterval()
{
   this.st = true;
}
stop();
