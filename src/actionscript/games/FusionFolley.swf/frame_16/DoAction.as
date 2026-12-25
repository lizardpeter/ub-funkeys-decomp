stop();
if(totalPoints < 0)
{
   g_numScore = 0;
}
else
{
   g_numScore = totalPoints;
}
endContainer.g_numScore = g_numScore;
if(crypto == 2 || crypto == 0)
{
   postGameLog();
   _global.myVolleyBall.xmlGameEnd.load(gameEndSubmitUrl + "?params=" + TEAEncrypt("freePlayID=" + freeplayid + "&score=" + endContainer.g_numScore + "&timeStamp=" + timeStamp, tKey));
}
else
{
   _global.myVolleyBall.t_fLoadGameEnd();
}
