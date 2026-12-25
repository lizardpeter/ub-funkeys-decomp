function g_fSetGameSize(a_numWidth, a_numHeight)
{
   g_numGameWidth = a_numWidth;
   g_numGameHeight = a_numHeight;
}
function sendScoresAfterGameOver(__freePlayId, __score)
{
   var _loc1_ = new LoadVars();
   var _loc2_ = new LoadVars();
   send_lv.freePlayID = __freePlayId;
   send_lv.score = __score;
   send_lv.sendAndLoad(gameEndSubmitUrl,result_lv,"POST");
   testtextfield += result_lv + " \n";
   endContainer.g_numScore = __score;
}
function t_fLoadGameEnd()
{
   mcResign.removeMovieClip();
   mcGameOver.removeMovieClip();
   if(mcGameEnd != undefined)
   {
      mcGameEnd.removeMovieClip();
   }
   endContainer.createEmptyMovieClip("mcGameEnd",g_numMsgDepth + 100);
   endContainer.createEmptyMovieClip("mcGameEndBack",g_numMsgDepth + 99);
   with(endContainer.mcGameEndBack)
   {
      var backColor = 0;
      beginFill(backColor,100);
      lineStyle(1,backColor,100);
      moveTo(0,0);
      lineTo(g_numGameWidth,0);
      lineTo(g_numGameWidth,g_numGameHeight);
      lineTo(0,g_numGameHeight);
      lineTo(0,0);
      endFill();
   }
   if(freeplayid != undefined)
   {
      downloadURL += affiliateId;
   }
   endContainer.mcGameEnd.loadMovie(endURL,mcGameEnd);
}
_global.myRevengeGame._x += 45;
_global.myRevengeGame._y += 110;
g_fSetGameSize(680,460);
if(freeplayid == undefined)
{
   loadVariables("config.txt",_global.myRevengeGame);
}
if(gameEndSubmitUrl == undefined)
{
   gameEndSubmitUrl = "http://freeplay.gamedek.com/gameend.aspx";
}
if(freeplayid != undefined)
{
   _global.myRevengeGame.xmlGameEnd.onLoad = function(success)
   {
      var _loc3_;
      var _loc4_;
      if(success)
      {
         trace(xmlGameEnd);
         _loc3_ = 0;
         while(_loc3_ < this.childNodes.length)
         {
            if(this.childNodes[_loc3_].nodeName.toLowerCase() == "gameend")
            {
               _loc4_ = 0;
               while(_loc4_ < this.childNodes[_loc3_].childNodes.length)
               {
                  if(this.childNodes[_loc3_].childNodes[_loc4_].nodeName.toLowerCase() == "game")
                  {
                     _global.myRevengeGame.endURL = this.childNodes[_loc3_].childNodes[_loc4_].attributes.url;
                     _global.myRevengeGame.affiliateId = this.childNodes[_loc3_].childNodes[_loc4_].attributes.affiliateId;
                     _loc3_ = this.childNodes.length;
                     _loc4_ = this.childNodes[_loc3_].childNodes.length;
                  }
                  _loc4_ = _loc4_ + 1;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         _global.myRevengeGame.t_fLoadGameEnd();
         delete this.onLoad;
      }
   };
}
endContainer.playAgain = function()
{
   _global.myRevengeGame.gotoAndPlay(5);
};
