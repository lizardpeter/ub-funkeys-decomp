_parent.setScore(points);
_parent.gameOver(points);
initStartVars();
if(crypto == 2 || crypto == 0)
{
   postGameLog();
   _global.myPrettyPonyGame.xmlGameEnd.load(gameEndSubmitUrl + "?params=" + TEAEncrypt("freePlayID=" + freeplayid + "&score=" + endContainer.g_numScore + "&timeStamp=" + timeStamp,tKey));
}
else
{
   _global.myPrettyPonyGame.t_fLoadGameEnd();
}
