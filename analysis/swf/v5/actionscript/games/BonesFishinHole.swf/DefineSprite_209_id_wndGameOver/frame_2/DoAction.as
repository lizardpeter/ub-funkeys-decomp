stop();
_parent.youWinSound.start();
_parent.Player.score += 10000;
_parent.Player.displayScore();
txtRound = _parent.Game.num_curr_round;
txtScore = _parent.Player.score;
_root.endRoundSound.start();
