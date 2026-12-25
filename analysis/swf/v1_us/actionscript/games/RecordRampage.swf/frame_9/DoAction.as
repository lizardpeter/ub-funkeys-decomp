stop();
if(freeplayid != undefined)
{
   sendScoresAfterGameOver(freeplayid,varScores);
   mcGameEnd.removeMovieClip();
   _global.mySkeetShoot.xmlGameEnd.load(gameEndSubmitUrl + "?freePlayID=" + freeplayid + "&score=" + varScores);
}
else
{
   endContainer.g_numScore = varScores;
   _global.mySkeetShoot.t_fLoadGameEnd();
}
