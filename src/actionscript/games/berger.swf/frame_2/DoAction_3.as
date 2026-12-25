function u_fStartGame()
{
   for(var i = 0; i < arrColumns.length; i++)
   {
      arrColumns[i]._visible = true;
      for(var j = 0; j < arrColumns[i].arrCards.length; j++)
      {
         arrColumns[i].arrCards[j]._visible = true;
      }
      arrColumns[i].swapDepths(10 + i);
      eval("mcPlayButton" + i).swapDepths(10000 + i);
      eval("mcPlayButton" + i)._visible = true;
   }
   fShowRunsLight();
   mcTimer.timesRunOut = fGameOver;
   fNextDeck();
   sndNewDeck.start();
   g_blnPlayEnable = false;
   mcSuperBonus._x = 287;
   mcSuperBonus._y = 224.5;
   mcSuperBonus.swapDepths(numMoveDepth - 90);
   mcSuperBonus.numMaxCnt = 1;
   mcSuperBonus.gotoAndPlay(2);
   g_blnGameStarted = true;
   finalScore = 0;
   _parent.gameStart();
}
function u_fInitGame()
{
   fInitColumns();
   fCreateDeck();
}
function u_fInitSounds()
{
   sndClick = new Sound(mcBg);
   sndClick.attachSound("Button_Click");
   sndTimerWarning = new Sound(mcBg);
   sndTimerWarning.attachSound("Timer_Warning");
   sndNewDeck = new Sound(mcBg);
   sndNewDeck.attachSound("NewDeck");
   sndCardOnStack = new Sound(mcBg);
   sndCardOnStack.attachSound("CardOnStack");
   sndDoor = new Sound(mcBg);
   sndDoor.attachSound("Door");
   sndCardFlip = new Sound(mcBg);
   sndCardFlip.attachSound("CardFlip");
   sndWrong = new Sound(mcBg);
   sndWrong.attachSound("wrong");
   sndRight = new Sound(mcBg);
   sndRight.attachSound("sndRight");
   sndSuperBonus = new Sound(mcBg);
   sndSuperBonus.attachSound("SuperBonus");
   sndThrowAway = new Sound(mcBg);
   sndThrowAway.attachSound("throwAway");
}
function u_fPreopenOptions()
{
   mcOptions.setBoard2d(blnLayout2d);
   mcOptions.setAnimation(blnAnimation);
}
function u_fChangeOptions()
{
   blnAnimation = mcOptions.blnAnimation;
   if(blnLayout2d != mcOptions.blnLayout2d)
   {
      blnLayout2d = mcOptions.blnLayout2d;
      fChangeLayout();
   }
}
function u_fGameOver(a_winnerid, a_reason)
{
}
function u_fInitPracticeGame() /*: 3 */
{
   g_objSAOptions.addItem("Show Totals", "0", "checkbox", "normal", new Array());
   g_objSAOptions.addItem("Preview Card", "0", "combobox", "normal", new Array({name: "AvailableValue", value: 0}, {name: "AvailableValue", value: 1}, {name: "AvailableValue", value: 2}, {name: "AvailableValue", value: 3}));
   g_objSAOptions.addItem("Decks", "1", "combobox", "normal", new Array({name: "AvailableValue", value: 1}, {name: "AvailableValue", value: 2}, {name: "AvailableValue", value: 3}));
   g_objSAOptions.addItem("Game Number", "1", "randomseed", "hidden", new Array({name: "MinValue", value: 1}, {name: "MaxValue", value: 256000}));
   g_objSAOptions.addItem("Time Limit", "1", "integernumeric", "normal", new Array({name: "MinValue", value: 1}, {name: "MaxValue", value: 10}));
}
function u_fXMLPracticeOptions(a_xmlPacket)
{
   switch(a_xmlPacket.attributes.name.toLowerCase())
   {
      case "decks":
         mcAvatar.numDecks = Number(a_xmlPacket.attributes.value);
         break;
      case "preview card":
         numCardPreview = Number(a_xmlPacket.attributes.value);
         break;
      case "show totals":
         blnShowTotals = g_fStr2Bln(a_xmlPacket.attributes.value.toLowerCase());
         break;
   }
}
u_fInitSounds();
