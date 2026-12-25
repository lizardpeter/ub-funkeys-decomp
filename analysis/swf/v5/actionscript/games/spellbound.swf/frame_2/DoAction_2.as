function u_fStartGame()
{
   mcTimer.timerWarning = fTimerWarning;
   mcTimer.timesRunOut = fTimeRunsOver;
   mcTimer.timeBonus = fTimeBonus;
   fNextRound();
   g_blnGameStarted = true;
   g_blnPlayEnable = true;
   _root._parent.gameStart();
}
function u_fInitGame()
{
   u_fInitSounds();
   fCreateFlippers();
   numOriginalSeed = g_numRandomSeed;
   var r = 0;
   var _loc2_;
   var _loc3_;
   var _loc1_;
   while(r < numRounds)
   {
      var i = 0;
      while(i < 100)
      {
         var randomSet = random(arrSets.length);
         var xmlSet = new XML(arrSets[randomSet]);
         arrSets.splice(randomSet,1);
         fParceWordXML(xmlSet);
         var _3LetterWord = 0;
         _loc2_ = 0;
         _loc3_ = 0;
         _loc1_ = 0;
         while(_loc1_ < arrWordLists.length)
         {
            if(_loc1_ == 0)
            {
               _3LetterWord = arrWordLists[_loc1_].length;
            }
            if(_loc1_ == 1)
            {
               _loc2_ = arrWordLists[_loc1_].length;
            }
            if(_loc1_ == 2)
            {
               _loc3_ = arrWordLists[_loc1_].length;
            }
            _loc1_ = _loc1_ + 1;
         }
         if(!(strMainWord.length > 6 && strNumberOfLetters == "6" || strMainWord.length == 6 && strNumberOfLetters != "6"))
         {
            if(!(_3LetterWord < 3 || _loc2_ < 1 || _loc3_ < 1))
            {
               arrChoosenSets.push(xmlSet);
               break;
            }
         }
         i++;
      }
      r++;
   }
   delete arrSets;
   fShowScore(playerScore);
}
function u_fInitSounds()
{
   snd_letterSelect = new Sound(gameSound);
   snd_levelComplete = new Sound(gameSound);
   snd_skip = new Sound(gameSound);
   snd_wordCorrect = new Sound(gameSound);
   snd_wordIncorrect = new Sound(gameSound);
   snd_letterSelect.attachSound("Letter_Select");
   snd_levelComplete.attachSound("Level_Complete");
   snd_skip.attachSound("Skip");
   snd_wordCorrect.attachSound("Word_Correct");
   snd_wordIncorrect.attachSound("Word_Incorrect");
}
function u_fGameOver(a_winnerid, a_reason)
{
   g_numScore = mcAvatar.getScore();
   showFinalScore();
   removeClips();
   mcHelp.removeMovieClip();
   trace("ITSOVER");
   gotoAndStop("GameEndFrame");
}
function u_fInitPracticeGame()
{
   g_objSAOptions.addItem("Show Solutions","true","checkbox","normal",new Array());
   g_objSAOptions.addItem("Rounds","1","integernumeric","normal",new Array({name:"MinValue",value:1},{name:"MaxValue",value:5}));
   g_objSAOptions.addItem("Number of Letters","6+","combobox","normal",new Array({name:"AvailableValue",value:"6"},{name:"AvailableValue",value:"6+"},{name:"AvailableValue",value:"7"}));
   g_objSAOptions.addItem("Time Limit","1","integernumeric","normal",new Array({name:"MinValue",value:1},{name:"MaxValue",value:10}));
   g_objSAOptions.addItem("Game Number","1","randomseed","hidden",new Array({name:"MinValue",value:1},{name:"MaxValue",value:256000}));
}
function u_fXMLPracticeOptions(a_xmlPacket)
{
   var _loc1_ = a_xmlPacket;
   numTotalTime = g_numGameTime;
   switch(_loc1_.attributes.name.toLowerCase())
   {
      case "rounds":
         numRounds = Number(_loc1_.attributes.value);
         break;
      case "show solutions":
         blnShowSolution = g_fStr2Bln(_loc1_.attributes.value.toLowerCase());
         break;
      case "number of letters":
         strNumberOfLetters = String(_loc1_.attributes.value);
      default:
         return;
   }
}
