stop();
musicSound.stop();
thisOne.stop();
ghostMoan2.stop();
endContainer.g_numScore = points;
mcGameEnd.removeMovieClip();
if(crypto == 2 || crypto == 0)
{
   xmlGameEnd.load(gameEndSubmitUrl + "?params=" + TEAEncrypt("freePlayID=" + freeplayid + "&score=" + endContainer.g_numScore + "&timeStamp=" + timeStamp, tKey));
}
else
{
   t_fLoadGameEnd();
}
okButtonAction = endContainer.playAgain;
