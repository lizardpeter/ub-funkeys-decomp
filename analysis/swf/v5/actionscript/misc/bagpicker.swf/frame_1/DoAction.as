function initBags()
{
   var startFrames_array = new Array(24,16,10,5,10,18,25,24,16,10,5,10,18,25,24,16,10,5,10,18,25);
   var plus_array = new Array(3,2,2,2,1,1,1,1,1,1);
   var minus_array = new Array(-3,-3,-3,-2,-2,-2,-2,-1,-1,-1);
   var i = 0;
   while(i < 21)
   {
      var bag_mc = this.popup_mc["bag" + i];
      if(bag_mc != null)
      {
         bag_mc.isOpened = false;
         bags_array.push(bag_mc);
         bag_mc.gotoAndPlay(startFrames_array[i]);
      }
      i++;
   }
   var rndIndex;
   var temp_array = bags_array.slice();
   rndIndex = Math.floor(Math.random() * temp_array.length);
   temp_array[rndIndex].bonus = 0;
   bagWithHenchman = temp_array[rndIndex];
   temp_array.splice(rndIndex,1);
   var i = 0;
   while(i < 10)
   {
      rndIndex = Math.floor(Math.random() * temp_array.length);
      temp_array[rndIndex].bonus = plus_array[i];
      temp_array.splice(rndIndex,1);
      i++;
   }
   var i = 0;
   while(i < 10)
   {
      rndIndex = Math.floor(Math.random() * temp_array.length);
      temp_array[rndIndex].bonus = minus_array[i];
      temp_array.splice(rndIndex,1);
      i++;
   }
   clearTimeout(nTimeout);
   nTimeout = setTimeout(this,"timeRunOut",60000);
}
function showHelp()
{
   this.clickOnHelp();
   this.popup_mc.container_mc.attachMovie("help_mc","help_mc",1);
   this._parent.popUp_cl.playPopUpSFX();
}
function showGameOver(__result)
{
   trace("showGameOver: " + __result);
   if(this.popup_mc.container_mc.gameover_mc != null)
   {
      return undefined;
   }
   var sResult = "";
   if(__result < 0)
   {
      if(isTimeRunOut)
      {
         sResult = "TOO SLOW.\nYOU LOST\n" + Math.abs(__result) + " COIN";
      }
      else
      {
         sResult = "YOU\nLOST\n" + Math.abs(__result) + " COIN";
      }
      if(__result < -1)
      {
         sResult += "S";
      }
   }
   else if(__result > 0)
   {
      sResult = "YOU\nWON\n" + __result + " COIN";
      if(__result > 1)
      {
         sResult += "S";
      }
   }
   else if(__result == 0)
   {
      sResult = "\nDRAW";
   }
   var gameover_mc = this.popup_mc.container_mc.attachMovie("gameover_mc","gameover_mc",2);
   gameover_mc.gameover_popup_mc._txt.text = sResult;
   clearTimeout(nTimeout);
   nTimeout = setTimeout(this,"clickOnClose",30000);
   this._parent.popUp_cl.playPopUpSFX();
}
function gameOver()
{
   trace("gameOver: ");
   this.showGameOver(nBalance);
}
function timeRunOut()
{
   trace("timeRunOut: ");
   if(bagWithHenchman == null)
   {
      return undefined;
   }
   isTimeRunOut = true;
   nBalance = -20 + nPositive;
   clickOnBag(bagWithHenchman);
}
function hideBags()
{
   trace("hideBags: " + bags_array.length);
   var cnt = bags_array.length;
   var i = 0;
   while(i < cnt)
   {
      trace(bags_array[i] + " " + bags_array[i].isOpened);
      if(bags_array[i].isOpened == false)
      {
         bags_array[i].gotoAndPlay("disappear");
      }
      i++;
   }
}
function clickOnBag(__bag)
{
   trace("clickOnBag: " + __bag + " bonus=" + __bag.bonus);
   if(isGameOver)
   {
      return undefined;
   }
   if(__bag.bonus == null)
   {
      return undefined;
   }
   this._parent.popUp_cl.playClickSFX();
   if(__bag.bonus == 0)
   {
      bagWithHenchman = null;
      __bag.gotoAndPlay("henchman");
      this._parent.popUp_cl.playAlertSFX();
      isGameOver = true;
      setTimeout(this,"hideBags",1000);
      clearTimeout(nTimeout);
      nTimeout = setTimeout(this,"gameOver",2000);
   }
   else if(__bag.bonus < 0)
   {
      __bag.gotoAndPlay("lose");
   }
   else if(__bag.bonus > 0)
   {
      nPositive += __bag.bonus;
      __bag.gotoAndPlay("won");
   }
   nBalance += __bag.bonus;
   __bag.isOpened = true;
}
function clickOnHelp(Void)
{
   this._parent.popUp_cl.playClickSFX();
}
function clickOnClose(Void)
{
   CLogger.trace("clickOnClose: ");
   clearTimeout(nTimeout);
   this._parent.popUp_cl.playClickSFX();
   this._parent.fightOver(nBalance);
}
var bags_array = new Array();
var nBalance = 0;
var nPositive = 0;
var isGameOver = false;
var bagWithHenchman;
var isTimeRunOut = false;
var nTimeout;
