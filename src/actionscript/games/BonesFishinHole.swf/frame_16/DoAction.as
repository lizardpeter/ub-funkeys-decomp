stop();
ambientLoop.stop();
musicLoopSound.stop();
bonusMsgMov.removeMovieClip();
_parent.setScore(player_points);
_parent.gameOver(player_points);
endContainer.g_numScore = splunge;
g_numScore = splunge;
mcGameEnd.removeMovieClip();
if(crypto == 2 || crypto == 0)
{
   trace("inWrong");
   postGameLog();
   _global.myFishingGame.xmlGameEnd.load(gameEndSubmitUrl + "?params=" + TEAEncrypt("freePlayID=" + freeplayid + "&score=" + endContainer.g_numScore + "&timeStamp=" + timeStamp, tKey));
}
else
{
   _global.myFishingGame.t_fLoadGameEnd();
}
