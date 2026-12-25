function stopIt()
{
   bStop = true;
   this.crowd2_sfx.stopSound();
   var i = 1;
   while(i < 11)
   {
      delete eval("funkey" + i).onEnterFrame;
      clearTimeout(crowdInt[i]);
      eval("funkey" + i).gotoAndStop(1);
      i++;
   }
}
function playIt()
{
   bStop = false;
   this.crowd2_sfx.playSound(10000);
   var i = 1;
   while(i < 11)
   {
      if(eval("funkey" + i))
      {
         showAnimation(i);
      }
      i++;
   }
}
function showAnimation(k)
{
   eval("funkey" + k).play();
   eval("funkey" + k).onEnterFrame = function()
   {
      str = String(this._name);
      if(str.length == 7)
      {
         num = Number(str.charAt(str.length - 1));
      }
      else if(str.length == 8)
      {
         num = Number(str.charAt(6) + str.charAt(7));
      }
      if(j == undefined || j == 0)
      {
         j = Math.floor(Math.random() * (4 - this._totalframes / 3)) + 1;
         if(j <= 0)
         {
            j = 1;
         }
      }
      if(this._currentframe == this._totalframes)
      {
         j--;
         if(j == 0)
         {
            this.gotoAndStop(1);
            clearTimeout(_root.crowdInt[num]);
            _root.crowdInt[num] = setTimeout(this._parent,"showAnimation",Math.floor(Math.random() * 7) * 1000,num);
            delete this.onEnterFrame;
         }
      }
   };
}
var bStop = true;
var crowdInt = Array();
var crowd2_sfx = this.attachMovie("soundfx_mc","crowd2_sfx",this.getNextHighestDepth());
this.crowd2_sfx.init("crowd2");
this._parent._parent.addSFXSound(this.crowd2_sfx);
stopIt();
