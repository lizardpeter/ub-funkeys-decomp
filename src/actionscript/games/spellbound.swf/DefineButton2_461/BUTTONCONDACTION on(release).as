if(_root.gameInPause || _root.bln_gameIsOver)
{
   return;
}
_root.shufflePressed = true;
fNextRound();
snd_skip.start();
