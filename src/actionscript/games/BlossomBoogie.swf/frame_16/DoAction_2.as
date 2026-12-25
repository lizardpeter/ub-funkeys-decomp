stop();
_parent.setScore(num_points);
_parent.gameOver(num_points);
if(freeplayid != undefined)
{
   sendScoresAfterGameOver(freeplayid, num_points);
   mcGameEnd.removeMovieClip();
   _global.myFlowerGame.xmlGameEnd.load(gameEndSubmitUrl + "?freePlayID=" + freeplayid + "&score=" + num_points);
}
else
{
   endContainer.g_numScore = num_points;
   _global.myFlowerGame.t_fLoadGameEnd();
}
