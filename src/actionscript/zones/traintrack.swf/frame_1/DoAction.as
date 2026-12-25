function runTrain()
{
   clearInterval(this.init);
   if(this._parent.isVisible != null && this._parent.isVisible == false)
   {
      this.init = setInterval(this,"runTrain",this.startMove);
      return undefined;
   }
   if(this.flag == false)
   {
      this.flag = true;
      var frm = this.maxFrm;
      this.onEnterFrame = function()
      {
         if(frm != 1)
         {
            this.gotoAndStop(frm);
         }
         else
         {
            this.gotoAndStop(frm);
            delete this.onEnterFrame;
         }
         frm--;
      };
   }
   else
   {
      this.flag = false;
      this.gotoAndPlay(2);
   }
}
stop();
var maxFrm = 337;
var flag;
var init;
var startMove;
this.startMove = Number(random(60000) + 120000);
this.init = setInterval(this,"runTrain",this.startMove);
