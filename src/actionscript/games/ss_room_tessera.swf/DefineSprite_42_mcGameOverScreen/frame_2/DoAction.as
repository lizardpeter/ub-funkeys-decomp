function playAgain()
{
   _parent.playAgain();
}
btnBack.useHandCursor = false;
stop();
trace("endURL: " + _parent.endURL);
_parent.g_numScore = g_numScore = _parent.MyApp.nScore;
endContainer.g_numScore = g_numScore;
if(_parent.crypto == 2 || _parent.crypto == 0)
{
   _parent.endContainerHolder = endContainer;
   _parent.xmlGameEnd.load(_parent.gameEndSubmitUrl + "?params=" + _parent.TEAEncrypt("freePlayID=" + _parent.freeplayid + "&score=" + endContainer.g_numScore + "&timeStamp=" + _parent.timeStamp, _parent.tKey));
}
else
{
   _parent.endContainerHolder = endContainer;
   _parent.t_fLoadGameEnd();
}
_parent.playAgain = function()
{
   trace(endContainer);
   trace(endContainer);
   _parent.MyApp.restartGame();
};
endContainer.playAgain = function()
{
   playAgain();
};
