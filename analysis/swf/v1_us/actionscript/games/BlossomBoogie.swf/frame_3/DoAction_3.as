function g_fSetGameSize(a_numWidth, a_numHeight)
{
   g_numGameWidth = a_numWidth;
   g_numGameHeight = a_numHeight;
}
function sendScoresAfterGameOver(__freePlayId, __score)
{
   var §result_lv:LoadVars§ = new LoadVars();
   var §send_lv:LoadVars§ = new LoadVars();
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
   endContainer.createEmptyMovieClip("mcGameEnd",100);
   endContainer.createEmptyMovieClip("mcGameEndBack",99);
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
   with(endContainer.mcGameEnd)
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
function downloadStandAlone()
{
   getURL(downloadURL,"_blank");
}
g_fSetGameSize(680,430);
if(freeplayid == undefined)
{
   loadVariables("config.txt",_global.myFlowerGame);
}
if(gameEndSubmitUrl == undefined)
{
   gameEndSubmitUrl = "http://freeplay.gamedek.com/gameend.aspx";
}
_global.myFlowerGame.xmlGameEnd = new XML();
if(freeplayid != undefined)
{
   _global.myFlowerGame.xmlGameEnd.onLoad = function(success)
   {
      var _loc3_ = this;
      var _loc1_;
      var _loc2_;
      if(success)
      {
         _loc1_ = 0;
         while(_loc1_ < _loc3_.childNodes.length)
         {
            if(_loc3_.childNodes[_loc1_].nodeName.toLowerCase() == "gameend")
            {
               _loc2_ = 0;
               while(_loc2_ < _loc3_.childNodes[_loc1_].childNodes.length)
               {
                  if(_loc3_.childNodes[_loc1_].childNodes[_loc2_].nodeName.toLowerCase() == "game")
                  {
                     _global.myFlowerGame.endURL = _loc3_.childNodes[_loc1_].childNodes[_loc2_].attributes.url;
                     _global.myFlowerGame.affiliateId = _loc3_.childNodes[_loc1_].childNodes[_loc2_].attributes.affiliateId;
                     _loc1_ = _loc3_.childNodes.length;
                     _loc2_ = _loc3_.childNodes[_loc1_].childNodes.length;
                  }
                  _loc2_ = _loc2_ + 1;
               }
            }
            _loc1_ = _loc1_ + 1;
         }
         _global.myFlowerGame.t_fLoadGameEnd();
         delete _loc3_.onLoad;
      }
   };
}
endContainer.playAgain = function()
{
   _global.myFlowerGame.gotoAndPlay(2);
};
endContainer.downloadStandAlone = function()
{
   getURL(_global.myFlowerGame.downloadURL,"_blank");
};
