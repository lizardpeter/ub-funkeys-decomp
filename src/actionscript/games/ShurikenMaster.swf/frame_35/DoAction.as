stop();
removeDarts();
deleteNumbers();
mcDialog.removeMovieClip();
mcEndGame.removeMovieClip();
mcHelp.removeMovieClip();
trace("DARTSLEFT:" + (dartsLeft + numHitSuccesses));
_parent.setScore(dartsLeft + numHitSuccesses);
_parent.gameOver(dartsLeft + numHitSuccesses);
g_numScore = dartsLeft;
endContainer.g_numScore = dartsLeft;
mcGameEnd.removeMovieClip();
if(crypto == 2 || crypto == 0)
{
   postGameLog();
   _global.myDarts.xmlGameEnd.load(gameEndSubmitUrl + "?params=" + TEAEncrypt("freePlayID=" + freeplayid + "&score=" + endContainer.g_numScore + "&timeStamp=" + timeStamp, tKey));
}
else
{
   trace("config");
   _global.myDarts.t_fLoadGameEnd();
}
