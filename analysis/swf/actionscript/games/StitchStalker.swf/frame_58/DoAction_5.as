MyTimer = function()
{
   this.myDate = new Date();
   this.startTime = this.myDate.getTime();
};
MyTimer.prototype.getCurrentTime = function()
{
   this.myDate = new Date();
   this.currentTime = this.myDate.getTime();
   this.deltaTime = this.currentTime - this.startTime;
   return this.deltaTime / 1000;
};
