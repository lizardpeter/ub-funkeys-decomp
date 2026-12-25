stop();
g_blnPracticeGame = true;
mcTimer.setTimer(240);
g_objUser.numUserId = 1;
g_objUser.blnActive = true;
g_numRandomSeed = Math.floor(Math.random() * 1000) + 1;
u_fInitGame();
u_fStartGame();
