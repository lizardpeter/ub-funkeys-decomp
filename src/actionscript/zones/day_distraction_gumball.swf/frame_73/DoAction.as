var frame_num = Math.floor(Math.random() * 25);
CLogger.trace("frame_num=" + frame_num);
if(frame_num == 24)
{
   this.gotoAndStop("money");
}
else if(frame_num < 12)
{
   this.gotoAndStop("bubblePops");
}
else
{
   this.gotoAndStop("blowing");
}
