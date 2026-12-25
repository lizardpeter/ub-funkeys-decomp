function playAgain()
{
   gotoAndStop(1);
}
mcHelp.removeMovieClip();
mcGameOver._visible = false;
Mouse.show();
holdingOnAMSG = false;
trace(varScores);
gamePause(true);
_parent.setScore(varScores);
_parent.gameOver(varScores);
mcHelp.removeMovieClip();
