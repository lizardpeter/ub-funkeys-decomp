function fParceWordXML(a_xmlPacket)
{
   var i = 0;
   var _loc2_;
   var _loc1_;
   var _loc3_;
   while(i < a_xmlPacket.childNodes.length)
   {
      if(a_xmlPacket.childNodes[0].nodeName.toLowerCase() == "wordset")
      {
         strMainWord = a_xmlPacket.childNodes[0].attributes.mainword.toUpperCase();
         _loc2_ = a_xmlPacket.childNodes[0].attributes.wordlist.split(",");
         arrWordLists.splice(0);
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            if(_loc2_[_loc1_].length >= minWordLength && _loc2_[_loc1_].length <= maxWordLength)
            {
               _loc3_ = _loc2_[_loc1_].length - minWordLength;
               if(arrWordLists[_loc3_] == undefined)
               {
                  arrWordLists[_loc3_] = new Array();
               }
               arrWordLists[_loc3_].push(_loc2_[_loc1_].toUpperCase());
            }
            _loc1_ = _loc1_ + 1;
         }
      }
      i++;
   }
}
function fCreateFlippers()
{
   loadingbone_mc.swapDepths(131);
   var i = 0;
   while(i < 6)
   {
      var Letter = attachMovie("CBigFlipper","mcMainWord" + i,100 + i);
      Letter.attachMovie("btnBigFlipper","button",100);
      with(Letter)
      {
         _x = 53 + i * 66;
         _y = 415;
         _width = 61;
         _height = 73.5;
         _visible = false;
         button.onRelease = function()
         {
            if(_root.gameInPause || _root.bln_gameIsOver)
            {
               return undefined;
            }
            _parent.releaseLetter(this._parent);
         };
      }
      var Letter = attachMovie("CBigFlipper","mcInputWord" + i,200 + i);
      with(Letter)
      {
         _x = 80 + i * 50;
         _y = 500;
         _width = 61;
         _height = 73.5;
         _visible = false;
      }
      i++;
   }
   var i = minWordLength;
   while(i < 7)
   {
      arrStacks[i - minWordLength] = new Array();
      var j = 0;
      while(j < 11)
      {
         arrStacks[i - minWordLength][j] = new Array();
         arrStacks[i - minWordLength][j].word = "";
         arrStacks[i - minWordLength][j].cnt = 0;
         arrStacks[i - minWordLength][j].enabled = true;
         var k = 0;
         while(k < i)
         {
            var Letter = attachMovie("CSmFlipper","mcUserWord" + (i * 100 + j * 10 + k),i * 100 + j * 10 + k);
            with(Letter)
            {
               _x = arrStartX[i - 3] + k * 20;
               _y = 86 + j * 25;
               _width = 24.6;
               _height = 28.1;
               _visible = false;
            }
            arrStacks[i - minWordLength][j][k] = Letter;
            k++;
         }
         j++;
      }
      i++;
   }
}
function fNextRound()
{
   var _loc1_;
   var _loc2_;
   var _loc3_;
   if(!g_blnGameOver)
   {
      if(numRounds == 0)
      {
         numRounds = numRoundsMax;
         numCurrRound = 0;
      }
      blnBonusUsed = false;
      numCurrRound++;
      numRounds--;
      mcRound.setLetter(numCurrRound.toString());
      mcRound.shuffle();
      fParceWordXML(arrChoosenSets[numCurrRound - 1]);
      if(boxesArray.length > 0)
      {
         var cnt = 0;
         while(cnt < boxesArray.length)
         {
            boxesArray[cnt].removeMovieClip();
            cnt++;
         }
         boxesArray.splice(0);
      }
      arrMainWord.splice(0);
      trace("startRound: " + numCurrRound + " word: " + strMainWord);
      _loc1_ = 0;
      while(_loc1_ < strMainWord.length)
      {
         arrMainWord.push(strMainWord.charAt(_loc1_));
         _loc1_ = _loc1_ + 1;
      }
      _loc1_ = minWordLength;
      while(_loc1_ < 7)
      {
         _loc2_ = 0;
         while(_loc2_ < 11)
         {
            arrStacks[_loc1_ - minWordLength][_loc2_].word = "";
            arrStacks[_loc1_ - minWordLength][_loc2_].cnt = 0;
            if(blnShowSolution)
            {
               if(_loc1_ == 6 && strNumberOfLetters == "6" && _loc2_ > 0)
               {
                  arrStacks[_loc1_ - minWordLength][_loc2_].enabled = false;
               }
               else
               {
                  arrStacks[_loc1_ - minWordLength][_loc2_].enabled = arrWordLists[_loc1_ - minWordLength].length >= _loc2_ + 1;
               }
            }
            else
            {
               arrStacks[_loc1_ - minWordLength][_loc2_].enabled = true;
            }
            var nextIndexTmp = Number(_loc2_);
            var k = 0;
            while(k < _loc1_)
            {
               var Letter = arrStacks[_loc1_ - minWordLength][_loc2_][k];
               var newColor = new Color(Letter);
               if(arrStacks[_loc1_ - minWordLength][_loc2_].enabled)
               {
                  newColor.setTransform(cNormalTransform);
                  if(k == 0)
                  {
                     _loc3_ = attachMovie("boxes_mc","mcUserBox" + _loc1_ * 100 + "_" + (_loc2_ * 10.5 + k),_loc1_ * 1000 + _loc2_ * 102 + k * 10);
                     _loc3_._x = arrStartX[_loc1_ - 3] - 10;
                     _loc3_._y = 86 + _loc2_ * 25;
                     boxesArray.push(_loc3_);
                     if(_loc1_ - minWordLength == 0)
                     {
                        _loc3_._x = arrStartX[_loc1_ - 3] - 15;
                        if(_loc2_ == 10)
                        {
                           _loc3_.gotoAndStop(2);
                        }
                     }
                     if(_loc1_ - minWordLength == 1)
                     {
                        _loc3_._x = arrStartX[_loc1_ - 3] - 10;
                        if(_loc2_ == 10)
                        {
                           _loc3_.gotoAndStop(4);
                        }
                        else
                        {
                           _loc3_.gotoAndStop(3);
                        }
                     }
                     if(_loc1_ - minWordLength == 2)
                     {
                        _loc3_._x = arrStartX[_loc1_ - 3] - 8;
                        if(_loc2_ == 10)
                        {
                           _loc3_.gotoAndStop(6);
                        }
                        else
                        {
                           _loc3_.gotoAndStop(5);
                        }
                     }
                     if(_loc1_ - minWordLength == 3)
                     {
                        _loc3_._x = arrStartX[_loc1_ - 3] - 6;
                        if(_loc2_ == 10)
                        {
                           _loc3_.gotoAndStop(8);
                        }
                        else
                        {
                           _loc3_.gotoAndStop(7);
                        }
                     }
                  }
               }
               else
               {
                  newColor.setTransform(cDarkTransform);
                  if(k == 0 && this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc2_ - 1) * 10.5 + k)] != undefined)
                  {
                     if(_loc1_ == 3)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc2_ - 1) * 10.5 + k)].gotoAndStop(2);
                     }
                     if(_loc1_ == 4)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc2_ - 1) * 10.5 + k)].gotoAndStop(4);
                     }
                     if(_loc1_ == 5)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc2_ - 1) * 10.5 + k)].gotoAndStop(6);
                     }
                     if(_loc1_ == 6)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc2_ - 1) * 10.5 + k)].gotoAndStop(8);
                     }
                  }
               }
               Letter.setLetterColor(16777215);
               if(Letter.getLetter() != "")
               {
                  Letter.clearLetter();
               }
               k++;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc1_ = _loc1_ + 1;
      }
      g_numRandomSeed = numOriginalSeed + numCurrRound;
      fMainWordShuffle();
      fShowFlippers();
      if(numCurrRound == 1)
      {
         mcTimer.startTimerAt(numTotalTime);
      }
      fShowMainWordEnable();
   }
}
function fShowFlippers()
{
   var i = 0;
   while(i < strMainWord.length)
   {
      eval("mcMainWord" + i)._visible = eval("mcInputWord" + i)._visible = true;
      i++;
   }
   var i = minWordLength;
   while(i < 8)
   {
      var j = 0;
      while(j < 11)
      {
         var k = 0;
         while(k < i)
         {
            arrStacks[i - minWordLength][j][k]._visible = true;
            k++;
         }
         j++;
      }
      i++;
   }
}
function fMainWordShuffle()
{
   if(g_blnGameOver)
   {
      return undefined;
   }
   fClearInputWord();
   var numLettersCnt = strNumberOfLetters != "6" ? arrMainWord.length : 5;
   var i = 0;
   while(i < numLettersCnt)
   {
      var numRandom = random(numLettersCnt);
      var saveLetter = arrMainWord[i];
      arrMainWord[i] = arrMainWord[numRandom];
      arrMainWord[numRandom] = saveLetter;
      i++;
   }
   var i = 0;
   while(i < arrMainWord.length)
   {
      var Letter = eval("mcMainWord" + i);
      if(strNumberOfLetters == "6" && i == 5)
      {
         if(blnBonusUsed)
         {
            Letter.setLetter("");
         }
         else
         {
            Letter.setLetter(arrMainWord[i]);
            if(g_blnRestoreGame)
            {
               Letter.showLetter();
            }
            else if(shufflePressed)
            {
               Letter.shuffle(i * 400);
            }
            else
            {
               Letter.shuffle(i * 5);
            }
            Letter.setLetterColor(16764006);
         }
      }
      else
      {
         Letter.setLetter(arrMainWord[i]);
         if(g_blnRestoreGame)
         {
            Letter.showLetter();
         }
         else if(shufflePressed)
         {
            Letter.shuffle(i * 400);
         }
         else
         {
            Letter.shuffle(i * 5);
         }
      }
      i++;
   }
}
function releaseLetter(a_BigLetter)
{
   var _loc1_ = a_BigLetter;
   var _loc2_;
   if(!(g_blnGameOver || !g_blnPlayEnable))
   {
      if(!_loc1_.enabled || _loc1_.getLetter() == "")
      {
         sndWrong.start();
      }
      else
      {
         snd_letterSelect.start();
         _loc2_ = _loc1_.getLetter();
         fAddLetter(_loc2_);
         fShowLatterEnable(_loc1_,false);
      }
   }
}
function pressKey(a_key)
{
   if(g_blnGameOver || !g_blnPlayEnable || bln_gameIsOver)
   {
      return undefined;
   }
   if(a_key == 13)
   {
      fEnterWord();
      return undefined;
   }
   if(a_key == 8)
   {
      fClearLastLetter();
      return undefined;
   }
   if(a_key == 46)
   {
      fClearInputWord();
      return undefined;
   }
   if(a_key < 65 || a_key > 90)
   {
      sndWrong.start();
      return undefined;
   }
   var char = chr(a_key);
   var i = 0;
   while(i < arrMainWord.length)
   {
      if(char == eval("mcMainWord" + i).getLetter() && eval("mcMainWord" + i).enabled)
      {
         fAddLetter(char);
         fShowLatterEnable(eval("mcMainWord" + i),false);
         return undefined;
      }
      i++;
   }
   sndWrong.start();
}
function fAddLetter(a_letter)
{
   var i = 0;
   while(i < arrMainWord.length)
   {
      var Letter = eval("mcInputWord" + i);
      if(Letter.getLetter() == "")
      {
         Letter.setLetter(a_letter);
         Letter.showLetter();
         return undefined;
      }
      i++;
   }
   sndWrong.start();
}
function fClearInputWord()
{
   clearInterval(clearWordInt);
   if(g_blnGameOver || !g_blnPlayEnable)
   {
      return undefined;
   }
   var i = 0;
   while(i < arrMainWord.length)
   {
      var Letter = eval("mcInputWord" + i);
      if(Letter.getLetter() != "")
      {
         Letter.clearLetter();
      }
      Letter.setLetterColor(16777215);
      i++;
   }
   fShowMainWordEnable();
}
function fClearLastLetter()
{
   if(g_blnGameOver || !g_blnPlayEnable)
   {
      return undefined;
   }
   var i = arrMainWord.length - 1;
   while(i >= 0)
   {
      var Letter = eval("mcInputWord" + i);
      if(Letter.getLetter() != "")
      {
         fShowLatterEnable(fGetLetter(Letter.getLetter(),true),true);
         Letter.clearLetter();
         return undefined;
      }
      i--;
   }
   sndWrong.start();
}
function callck()
{
   blnNoClick = false;
   clearInterval(intervalIDNow);
}
function fEnterWord()
{
   if(g_blnGameOver || !g_blnPlayEnable || blnNoClick == true)
   {
      return undefined;
   }
   blnNoClick = true;
   intervalIDNow = setInterval(callck,500);
   var strNewWord = "";
   var i = 0;
   while(i < arrMainWord.length)
   {
      var strLetter = eval("mcInputWord" + i).getLetter();
      if(strLetter == "")
      {
         break;
      }
      strNewWord += strLetter;
      i++;
   }
   if(strNewWord.length < minWordLength)
   {
      fIncorrectWord();
      return undefined;
   }
   fCheckNewWord(strNewWord,false);
}
function fCheckNewWord(a_NewWord, a_bonus)
{
   var blnIsBonus = a_bonus;
   var index = a_NewWord.length - minWordLength;
   var i = 0;
   while(i < arrWordLists[index].length)
   {
      if(arrWordLists[index][i] == a_NewWord)
      {
         if(!g_blnRestoreGame)
         {
            var wordValue = 0;
            var j = 0;
            while(j < a_NewWord.length)
            {
               wordValue += arrLetterValue[a_NewWord.charAt(j)];
               j++;
            }
            deltaScore = wordValue * (5 + a_NewWord.length);
         }
         if(blnIsBonus || strNumberOfLetters == "6" && !blnBonusUsed && !mcMainWord5.enabled)
         {
            deltaScore *= 2;
            snd_wordCorrect.start();
            blnBonusUsed = true;
            mcMainWord5.setLetter("");
            if(g_blnRestoreGame)
            {
               mcMainWord5.showLetter();
            }
            else
            {
               mcMainWord5.shuffle((random(5) + 5) * 100);
            }
            blnIsBonus = true;
         }
         else
         {
            snd_wordCorrect.start();
         }
         if(!g_blnRestoreGame)
         {
            playerScore += deltaScore;
            fShowScore(playerScore);
         }
         arrWordLists[index].splice(i,1);
         fAddToStack(a_NewWord,blnIsBonus);
         fClearInputWord();
         if(blnIsBonus)
         {
            fDeleteWasteWords();
         }
         if(!g_blnRestoreGame)
         {
            fCheckGameOver();
         }
         return undefined;
      }
      i++;
   }
   fIncorrectWord();
   trace("word not found: " + a_NewWord + ".");
}
function fIncorrectWord()
{
   var i = 0;
   while(i < arrMainWord.length)
   {
      var Letter = eval("mcInputWord" + i);
      if(Letter.getLetter() != "")
      {
         Letter.setLetter("X");
         Letter.setLetterColor(13369344);
      }
      i++;
   }
   clearWordInt = setInterval(fClearInputWord,300);
   snd_wordIncorrect.start();
}
function fAddToStack(a_word, a_bonus)
{
   var nLength = a_word.length;
   var _loc2_;
   var _loc1_;
   var _loc3_;
   if(!(nLength < minWordLength || nLength > maxWordLength))
   {
      _loc2_ = nLength - minWordLength;
      var nRow = 0;
      var nMaxCnt = arrStacks[_loc2_][0].cnt;
      var nMaxCntRow = 0;
      _loc1_ = 0;
      while(_loc1_ < arrStacks[_loc2_].length)
      {
         if(arrStacks[_loc2_][_loc1_].cnt >= nMaxCnt)
         {
            nMaxCnt = arrStacks[_loc2_][_loc1_].cnt;
            nMaxCntRow = _loc1_;
         }
         if(arrStacks[_loc2_][_loc1_].word == "")
         {
            nRow = _loc1_;
            break;
         }
         _loc1_ = _loc1_ + 1;
      }
      if(nRow == arrStacks[_loc2_].length - 1 && arrWordLists[_loc2_].length > 0)
      {
         trace("have not free flippers for: " + a_word);
         if(nMaxCntRow == arrStacks[_loc2_].length - 2)
         {
            nRow = 0;
         }
         else
         {
            nRow = nMaxCntRow + 1;
         }
      }
      arrStacks[_loc2_][nRow].word = a_word;
      arrStacks[_loc2_][nRow].cnt++;
      _loc1_ = 0;
      while(_loc1_ < nLength)
      {
         _loc3_ = arrStacks[_loc2_][nRow][_loc1_];
         _loc3_.setLetter(a_word.charAt(_loc1_));
         if(a_bonus)
         {
            _loc3_.setLetterColor(16764006);
         }
         if(g_blnRestoreGame)
         {
            _loc3_.showLetter();
         }
         else
         {
            _loc3_.shuffle(_loc1_ * 500);
         }
         _loc1_ = _loc1_ + 1;
      }
      if(!g_blnRestoreGame)
      {
         var oCenter = nLength >= 5 ? arrStacks[_loc2_][nRow][2] : arrStacks[_loc2_][nRow][1];
         var depth = nBonusDepth++;
         var bonus = attachMovie("mcBonusScore","bonus" + depth,depth);
         bonus.nBonus = deltaScore;
         bonus._x = oCenter._x - 10;
         bonus._y = oCenter._y - 10;
      }
   }
}
function fDeleteWasteWords()
{
   x = getTimer();
   var strLeftLetters = "";
   var i = 0;
   while(i < 6)
   {
      strLeftLetters += eval("mcMainWord" + i).getLetter();
      i++;
   }
   var i = 0;
   while(i < 6)
   {
      var j = arrWordLists[i].length - 1;
      while(j >= 0)
      {
         var strTempWord = arrWordLists[i][j];
         var strTempMain = strLeftLetters;
         var k = 0;
         while(k < strTempWord.length)
         {
            var index = strTempMain.indexOf(strTempWord.charAt(k));
            if(index < 0)
            {
               arrWordLists[i].splice(j,1);
               break;
            }
            strTempMain = strTempMain.substr(0,index).concat(strTempMain.substr(index + 1));
            k++;
         }
         j--;
      }
      i++;
   }
   trace("Result after DeleteWaste: " + arrWordLists);
   fHideWasteFlippers();
}
function fHideWasteFlippers()
{
   var _loc1_;
   var _loc3_;
   var _loc2_;
   if(blnShowSolution)
   {
      _loc1_ = minWordLength;
      while(_loc1_ < 8)
      {
         var freeRowCnt = 0;
         _loc3_ = 0;
         while(_loc3_ < 11)
         {
            if(arrStacks[_loc1_ - minWordLength][_loc3_].word == "")
            {
               freeRowCnt++;
               if(freeRowCnt > arrWordLists[_loc1_ - minWordLength].length)
               {
                  arrStacks[_loc1_ - minWordLength][_loc3_].enabled = false;
                  _loc2_ = 0;
                  while(_loc2_ < _loc1_)
                  {
                     var newColor = new Color(arrStacks[_loc1_ - minWordLength][_loc3_][_loc2_]);
                     newColor.setTransform(cDarkTransform);
                     this["mcUserBox" + _loc1_ * 100 + "_" + (_loc3_ * 10.5 + _loc2_)].removeMovieClip();
                     if(_loc1_ == 3)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc3_ - 1) * 10.5 + _loc2_)].gotoAndStop(2);
                     }
                     if(_loc1_ == 4)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc3_ - 1) * 10.5 + _loc2_)].gotoAndStop(4);
                     }
                     if(_loc1_ == 5)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc3_ - 1) * 10.5 + _loc2_)].gotoAndStop(6);
                     }
                     if(_loc1_ == 6)
                     {
                        this["mcUserBox" + _loc1_ * 100 + "_" + ((_loc3_ - 1) * 10.5 + _loc2_)].gotoAndStop(8);
                     }
                     _loc2_ = _loc2_ + 1;
                  }
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
}
function fCheckGameOver()
{
   var _loc1_ = minWordLength;
   while(_loc1_ < 8)
   {
      if(arrWordLists[_loc1_ - minWordLength].length > 0)
      {
         return;
      }
      _loc1_ = _loc1_ + 1;
   }
   if(numRounds > 0)
   {
      fGameOver();
   }
   else
   {
      mcTimer.startTimeBonus();
      bln_gameIsOver = true;
   }
}
function fTimeRunsOver()
{
   snd_levelComplete.start();
   bln_gameIsOver = true;
   _root._parent.gameOver(playerScore);
}
function fGameOver()
{
   if(numRounds > 0)
   {
      trace("next round");
      if(!g_blnRestoreGame)
      {
         bln_gameIsOver = false;
         fNextRound();
      }
   }
   else
   {
      trace("game over: score " + playerScore);
   }
}
function fTimeBonus()
{
   playerScore += 10;
   fShowScore(playerScore);
}
function fShowMainWordEnable()
{
   var i = arrMainWord.length - 1;
   while(i >= 0)
   {
      if(i == 5 && blnBonusUsed && strNumberOfLetters == "6")
      {
         fShowLatterEnable(mcMainWord6,true);
      }
      else
      {
         fShowLatterEnable(eval("mcMainWord" + i),true);
      }
      i--;
   }
}
function fShowLatterEnable(a_letter, a_flag)
{
   var newColor = new Color(a_letter);
   if(a_flag)
   {
      a_letter.enabled = true;
      if(a_letter == mcMainWord5)
      {
         newColor.setTransform(cRedTransform);
      }
      else
      {
         newColor.setTransform(cBlackTransform);
      }
   }
   else
   {
      a_letter.enabled = false;
      newColor.setTransform(cDarkTransform);
   }
}
function fGetLetter(a_letter, a_flag)
{
   if(a_flag)
   {
      var i = arrMainWord.length - 1;
      while(i >= 0)
      {
         var Letter = eval("mcMainWord" + i);
         if(!Letter.enabled && Letter.getLetter() == a_letter)
         {
            return Letter;
         }
         i--;
      }
   }
   else
   {
      var i = 0;
      while(i < arrMainWord.length)
      {
         var Letter = eval("mcMainWord" + i);
         if(Letter.enabled && Letter.getLetter() == a_letter)
         {
            return Letter;
         }
         i++;
      }
   }
   return null;
}
function fShowScore(a_score)
{
   var strScore = a_score.toString();
   if(strScore.length >= 5)
   {
      strScore = strScore.substr(strScore.length - 5);
   }
   else
   {
      var strZero = "00000";
      strScore = strZero.substr(0,5 - strScore.length) + strScore;
   }
   var i = 1;
   while(i < 6)
   {
      var oDigit = eval("mcScore" + i);
      var sDigit = strScore.charAt(i - 1);
      if(oDigit.getLetter() != sDigit)
      {
         oDigit.setLetter(sDigit);
         if(g_blnRestoreGame)
         {
            oDigit.showLetter();
         }
         else
         {
            oDigit.shuffle((random(4) + 1) * 40);
         }
      }
      i++;
   }
}
function fTimerWarning()
{
   sndTimerWarning.start();
   mcTimer.timerWarning = null;
}
function removeClips()
{
   mcHelp.removeMovieClip();
   mcSuperBonus.removeMovieClip();
   mcTimer.stopTimer();
   mcGameOver.removeMovieClip();
   mcResign.removeMovieClip();
   var i = 0;
   while(i < arrMainWord.length)
   {
      var Letter = eval("mcInputWord" + i);
      Letter.removeMovieClip();
      i++;
   }
   var i = 0;
   while(i < arrMainWord.length)
   {
      var Letter = eval("mcMainWord" + i);
      Letter.removeMovieClip();
      i++;
   }
   var i = minWordLength;
   while(i < 8)
   {
      var j = 0;
      while(j < 7)
      {
         var k = 0;
         while(k < i)
         {
            arrStacks[i - minWordLength][j][k].removeMovieClip();
            k++;
         }
         j++;
      }
      i++;
   }
   CBigFlipper.removeMovieClip();
   btnBigFlipper.removeMovieClip();
}
function gamePause(__flag)
{
   gameInPause = __flag;
   if(gameInPause)
   {
      mcTimer.stopTimer();
   }
   else
   {
      mcTimer.startTimer();
   }
}
mcHelp.swapDepths(100002);
var gameInPause = false;
var bln_gameIsOver = false;
var blnShowSolution = true;
var numRounds = 1;
var numTotalTime = 10;
var strNumberOfLetters = "6";
var xmlWord = new XML();
var arrChoosenSets = new Array();
var boxesArray = new Array();
var numOriginalSeed = 0;
scoreTextFiled_txt.text = 0;
var arrLetterValue = new Array();
arrLetterValue.A = 1;
arrLetterValue.B = 3;
arrLetterValue.C = 3;
arrLetterValue.D = 2;
arrLetterValue.E = 1;
arrLetterValue.F = 4;
arrLetterValue.G = 2;
arrLetterValue.H = 4;
arrLetterValue.I = 1;
arrLetterValue.J = 8;
arrLetterValue.K = 5;
arrLetterValue.L = 1;
arrLetterValue.M = 3;
arrLetterValue.N = 1;
arrLetterValue.O = 1;
arrLetterValue.P = 3;
arrLetterValue.Q = 10;
arrLetterValue.R = 1;
arrLetterValue.S = 1;
arrLetterValue.T = 1;
arrLetterValue.U = 1;
arrLetterValue.V = 4;
arrLetterValue.W = 4;
arrLetterValue.X = 8;
arrLetterValue.Y = 4;
arrLetterValue.Z = 10;
var playerScore = 0;
var strMainWord = "";
var blnBonusUsed = false;
var arrWordLists = new Array();
var arrStacks = new Array();
var arrMainWord = new Array();
var arrStartX = new Array(90,186,313,458);
var maxWordLength = 6;
var minWordLength = 3;
var deltaScore = 0;
var clearWordInt = 0;
var numCurrRound = 0;
var cNormalTransform = new Object({ra:"100",rb:"0",ga:"100",gb:"0",ba:"100",bb:"0",aa:"100",ab:"0"});
var cRedTransform = new Object({ra:"100",rb:"0",ga:"0",gb:"0",ba:"0",bb:"0",aa:"100",ab:"0"});
var cBlackTransform = new Object({ra:"0",rb:"0",ga:"0",gb:"0",ba:"0",bb:"0",aa:"100",ab:"0"});
var cDarkTransform = new Object({ra:"100",rb:"-35",ga:"100",gb:"-35",ba:"100",bb:"-35",aa:"100",ab:"0"});
var nBonusDepth = 2000;
