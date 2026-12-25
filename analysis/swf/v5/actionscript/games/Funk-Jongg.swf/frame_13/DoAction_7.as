function gamePause(flag)
{
   if(flag == true)
   {
      if(!msgIsUp)
      {
         mcTimer.stopTimer();
      }
   }
   else
   {
      mcTimer.startTimer();
   }
}
function fInitSetArray()
{
   arrSet.splice(0);
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < 15)
   {
      arrSet[_loc2_] = new Array(8);
      _loc1_ = 0;
      while(_loc1_ < 8)
      {
         arrSet[_loc2_][_loc1_] = new Array();
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function fInitAllTiles()
{
   var _loc1_ = 0;
   while(_loc1_ < arrTiles.length)
   {
      arrTiles[_loc1_]._x = numDeckX;
      arrTiles[_loc1_]._y = numDeckY;
      arrTiles[_loc1_]._visible = false;
      arrTiles[_loc1_].numLayer = 0;
      arrTiles[_loc1_].removing = false;
      arrTiles[_loc1_].freeTop = false;
      arrTiles[_loc1_].freeSide = false;
      arrTiles[_loc1_].arrSet = new Array({x:-1,y:-1});
      arrTiles[_loc1_].swapDepths(100 + _loc1_);
      _loc1_ = _loc1_ + 1;
   }
   arrDeck = arrTiles.slice(0);
   objFirstSelected = null;
}
function fHideAllTiles()
{
   var _loc1_ = arrDeck.length - 1;
   while(_loc1_ >= 0)
   {
      arrDeck[_loc1_]._visible = false;
      _loc1_ = _loc1_ - 1;
   }
}
function fShowAllTiles()
{
   var _loc1_ = arrDeck.length - 1;
   while(_loc1_ >= 0)
   {
      arrDeck[_loc1_]._visible = true;
      _loc1_ = _loc1_ - 1;
   }
}
function fRemoveAllTiles()
{
   var _loc1_ = arrTiles.length - 1;
   while(_loc1_ >= 0)
   {
      arrTiles[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ - 1;
   }
   arrTiles.splice(0);
}
function fCreateTiles()
{
   fRemoveAllTiles();
   var numCnt = arrTilesDef.length;
   var numTilesCnt = 0;
   var i = 0;
   while(i < numCnt)
   {
      var j = 0;
      while(j < arrTilesDef[i].copy)
      {
         numTilesCnt++;
         createEmptyMovieClip("Tile" + numTilesCnt,100 + numTilesCnt);
         var newTile = eval("Tile" + numTilesCnt);
         newTile._visible = false;
         newTile.clipName = arrTilesDef[i].clipName;
         newTile.name = arrTilesDef[i].name;
         newTile.suit = arrTilesDef[i].suit;
         newTile.cost = arrTilesDef[i].cost;
         newTile.match = arrTilesDef[i].match;
         newTile.hint = arrTilesDef[i].hint;
         newTile.attachMovie(strPrefix + arrTilesDef[i].clipName,"image",1);
         if(newTile.image.animation != undefined)
         {
            newTile.image.animation.gotoAndStop(1);
         }
         newTile.attachMovie(strPrefix + "TileBtn","button",2);
         newTile.button._x = numTileWidth / 2;
         newTile.button._y = numTileHeight / 2;
         arrTiles.push(newTile);
         j++;
      }
      i++;
   }
}
function fShowHintForTile(a_Tile)
{
   var _loc1_ = a_Tile;
   mcHint.tile.removeMovieClip();
   mcHint.txtTileName.text = "";
   mcHint.txtPoints.text = "";
   if(fIsTopFree(_loc1_) != false)
   {
      if(blnAnimation && _loc1_.image.animation != undefined)
      {
         _loc1_.image.animation.gotoAndPlay(2);
      }
      hintSound = new Sound(this);
      hintSound.attachSound("tile_rollover");
      hintSound.start();
      mcHint.attachMovie("front " + _loc1_.clipName,"Tile",1);
      mcHint.tile._x = (- mcHint.tile._width) / 2;
      mcHint.tile._y = (- mcHint.tile._height) / 2;
      mcHint.txtTileName.text = _loc1_.hint;
      mcHint.txtPoints.text = "value: " + _loc1_.cost;
   }
}
function fDecodeTilesSet(a_set)
{
   var numCnt = Math.floor(a_set.length / 3);
   var _loc1_ = 0;
   var _loc2_;
   var _loc3_;
   while(_loc1_ < numCnt)
   {
      if(arrDeck[_loc1_] == undefined)
      {
         break;
      }
      _loc2_ = a_set.substr(_loc1_ * 3,3);
      var x = _loc2_.charCodeAt(0) - 64;
      _loc3_ = _loc2_.charCodeAt(1) - 65;
      var layer = _loc2_.charCodeAt(2) - 65;
      arrDeck[_loc1_].arrSet[0].x = x;
      arrDeck[_loc1_].arrSet[0].y = _loc3_;
      arrDeck[_loc1_].numLayer = layer;
      arrSet[x][_loc3_].push(arrDeck[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
}
function fArrangeTiles2D()
{
   var numCnt = arrDeck.length;
   var _loc1_ = 0;
   var _loc3_;
   var _loc2_;
   while(_loc1_ < numCnt)
   {
      var x = arrDeck[_loc1_].arrSet[0].x;
      _loc3_ = arrDeck[_loc1_].arrSet[0].y;
      _loc2_ = arrDeck[_loc1_].numLayer;
      arrDeck[_loc1_]._x = numGridX + numTileWidth * x;
      arrDeck[_loc1_]._y = numGridY + numTileHeight * _loc3_ - (_loc2_ - 1) * numTileThickness;
      arrDeck[_loc1_].numDepth = 2000 + _loc2_ + _loc3_ * 1000 + 10 * (numSetX - x);
      arrDeck[_loc1_].swapDepths(arrDeck[_loc1_].numDepth);
      var newColor = new Color(arrDeck[_loc1_]);
      newColor.setTransform(arrColorTransform[_loc2_ - 1]);
      _loc1_ = _loc1_ + 1;
   }
}
function fArrangeTiles3D()
{
   var numCnt = arrDeck.length;
   var _loc1_ = 0;
   var _loc3_;
   var _loc2_;
   while(_loc1_ < numCnt)
   {
      var x = arrDeck[_loc1_].arrSet[0].x;
      _loc3_ = arrDeck[_loc1_].arrSet[0].y;
      _loc2_ = arrDeck[_loc1_].numLayer - 1;
      arrDeck[_loc1_]._x = -10 + 36 * x + 22.4 * _loc3_ + _loc2_ * 2;
      arrDeck[_loc1_]._y = 190 - 12.4 * x + 38.4 * _loc3_ - _loc2_ * 13.5;
      arrDeck[_loc1_].numDepth = 2000 + _loc2_ + _loc3_ * 1000 + 10 * (numSetX - x);
      arrDeck[_loc1_].swapDepths(arrDeck[_loc1_].numDepth);
      var newColor = new Color(arrDeck[_loc1_]);
      newColor.setTransform(arrColorTransform[_loc2_]);
      _loc1_ = _loc1_ + 1;
   }
}
function fSuffleTiles()
{
   var numLength = arrDeck.length;
   var _loc1_ = 0;
   var _loc2_;
   var _loc3_;
   while(_loc1_ < numLength)
   {
      _loc2_ = g_fGetRandomValue(numLength);
      _loc3_ = arrDeck[_loc1_];
      arrDeck[_loc1_] = arrDeck[_loc2_];
      arrDeck[_loc2_] = _loc3_;
      _loc1_ = _loc1_ + 1;
   }
}
function fClickOnTile(a_Tile)
{
   clickTile = new Sound(this);
   clickTile.attachSound("tile_select");
   clickTile.start();
   if(a_Tile.removing)
   {
      return undefined;
   }
   fSelectTile(a_Tile,g_objUser.numUserId);
}
function fSelectTile(a_Tile, a_UserId)
{
   var _loc1_ = a_Tile;
   var _loc2_;
   var _loc3_;
   if(objFirstSelected != null)
   {
      if(objFirstSelected == _loc1_)
      {
         fShowTileSelected(_loc1_,false);
         objFirstSelected = null;
      }
      else if(!fCheckIsTileFree(_loc1_))
      {
         trace("============================== SECOND NOT FREE " + _loc1_);
         sndWrong.start();
      }
      else
      {
         _loc2_ = objFirstSelected._name;
         _loc3_ = _loc1_._name;
         if(fCheckMatchForPair(objFirstSelected,_loc1_))
         {
            fShowTileSelected(_loc1_,true);
            fRemovePairOfTiles(objFirstSelected,_loc1_,a_UserId);
            if(a_UserId == g_objUser.numUserId)
            {
               mcAvatar.numRemovePairs++;
               if(!g_blnRestoreGame)
               {
                  fSendStepToServer(_loc2_,_loc3_);
               }
            }
         }
         else
         {
            fShowTileSelected(objFirstSelected,false);
            fShowTileSelected(_loc1_,true);
            objFirstSelected = _loc1_;
            sndWrong.start();
         }
      }
   }
   else if(!fCheckIsTileFree(_loc1_))
   {
      trace("============================== FIRST NOT FREE " + _loc1_);
      if(!g_blnRestoreGame)
      {
         sndWrong.start();
      }
   }
   else
   {
      fShowTileSelected(_loc1_,true);
      objFirstSelected = _loc1_;
      sndClick.start();
   }
}
function fCheckMatchForPair(a_Tile1, a_Tile2)
{
   var _loc1_ = a_Tile1;
   var _loc2_ = a_Tile2;
   if(_loc1_ == undefined || _loc2_ == undefined)
   {
      return false;
   }
   if(!fIsTopFree(_loc1_) || !fIsTopFree(_loc2_))
   {
      return false;
   }
   if(_loc1_.match == "clip" && _loc2_.match == "clip" && _loc1_.clipName == _loc2_.clipName)
   {
      return true;
   }
   if(_loc1_.match == "suit" && _loc2_.match == "suit" && _loc1_.suit == _loc2_.suit)
   {
      return true;
   }
   return false;
}
function fRemovePairOfTiles(a_Tile1, a_Tile2, a_UserId)
{
   var _loc1_ = a_Tile1;
   var _loc2_ = a_Tile2;
   if(!g_blnRestoreGame)
   {
      sndCorrect.start();
   }
   objFirstSelected = null;
   var blnReshuffle = false;
   var _loc3_ = _loc1_.cost;
   fRemoveFromSet(_loc1_);
   fRemoveFromDeck(_loc1_);
   _loc1_.removing = true;
   if(_loc1_.freeSide == "left")
   {
      _loc1_.swapDepths(2000 + _loc1_.arrSet[0].y * 1000 + 500);
   }
   if(_loc1_.image.animation == undefined || !blnAnimation)
   {
      _loc1_.step = 0;
      arrRemoving.push(_loc1_);
   }
   else
   {
      _loc1_.image.gotoAndPlay(2);
   }
   if(_loc2_ != null)
   {
      fRemoveFromSet(_loc2_);
      fRemoveFromDeck(_loc2_);
      _loc2_.removing = true;
      if(_loc2_.freeSide == "left")
      {
         _loc2_.swapDepths(2000 + _loc2_.arrSet[0].y * 1000 + 500);
      }
      if(_loc2_.image.animation == undefined || !blnAnimation)
      {
         _loc2_.step = 0;
         arrRemoving.push(_loc2_);
      }
      else
      {
         _loc2_.image.gotoAndPlay(2);
      }
   }
   if(numPoints != 0)
   {
      var numPoints = arrDeck.length * _loc3_ / 2;
      mcAvatar.changeScore(numPoints);
   }
   if(arrDeck.length <= 1)
   {
      if(arrSets.length > 0)
      {
         fDealNewTileset();
      }
      else
      {
         clearedAllTilesSound = new Sound(this);
         clearedAllTilesSound.attachSound("puzzel_complete");
         clearedAllTilesSound.start();
         _parent.setScore(mcAvatar.numScore);
         _parent.gameOver(mcAvatar.numScore);
         fGameOver("Game Over");
      }
   }
   addToLog("remove tile1: " + _loc1_ + "  tile1: " + _loc2_ + " currentScore: " + mcAvatar.getScore() + "\n");
   fCheckNoMoreMatches();
}
function fQuickReshuffle()
{
   clearInterval(numReshuffleInt);
   fReshuffle(0);
   fEndReshuffle();
}
function fStartReshuffle()
{
   if(arrDeck.length <= 1)
   {
      return undefined;
   }
   blnReshuffling = true;
   mcTimer.stopTimer();
   g_blnPlayEnable = false;
   g_blnStepExecute = false;
}
function fReshuffle(a_num)
{
   var numLength = arrDeck.length;
   var numSlice = !(g_blnRestoreGame || !blnAnimation) ? Math.ceil(numLength / 20) : numLength;
   var numStart = a_num * numSlice;
   var numEnd = (a_num + 1) * numSlice;
   if(numEnd >= numLength)
   {
      numEnd = numLength;
   }
   var _loc1_ = numStart;
   var _loc2_;
   var _loc3_;
   while(_loc1_ < numEnd)
   {
      _loc2_ = g_fGetRandomValue(numLength);
      if(arrDeck[_loc1_] == undefined)
      {
         break;
      }
      _loc3_ = new Object();
      _loc3_.arrSet = arrDeck[_loc1_].arrSet.slice(0);
      _loc3_.numLayer = arrDeck[_loc1_].numLayer;
      _loc3_.numDepth = arrDeck[_loc1_].numDepth;
      _loc3_.x = arrDeck[_loc1_]._x;
      _loc3_.y = arrDeck[_loc1_]._y;
      fRemoveFromSet(arrDeck[_loc1_]);
      arrSet[arrDeck[_loc2_].arrSet[0].x][arrDeck[_loc2_].arrSet[0].y].push(arrDeck[_loc1_]);
      arrDeck[_loc1_].arrSet = arrDeck[_loc2_].arrSet.slice(0);
      arrDeck[_loc1_].numLayer = arrDeck[_loc2_].numLayer;
      arrDeck[_loc1_].numDepth = arrDeck[_loc2_].numDepth;
      arrDeck[_loc1_].freeTop = false;
      arrDeck[_loc1_].freeSide = false;
      arrDeck[_loc1_]._x = arrDeck[_loc2_]._x;
      arrDeck[_loc1_]._y = arrDeck[_loc2_]._y;
      arrDeck[_loc1_]._visible = false;
      fRemoveFromSet(arrDeck[_loc2_]);
      arrSet[_loc3_.arrSet[0].x][_loc3_.arrSet[0].y].push(arrDeck[_loc2_]);
      arrDeck[_loc2_].arrSet = _loc3_.arrSet.slice(0);
      arrDeck[_loc2_].numLayer = _loc3_.numLayer;
      arrDeck[_loc2_].numDepth = _loc3_.numDepth;
      arrDeck[_loc2_].freeTop = false;
      arrDeck[_loc2_].freeSide = false;
      arrDeck[_loc2_]._x = _loc3_.x;
      arrDeck[_loc2_]._y = _loc3_.y;
      arrDeck[_loc1_].swapDepths(arrDeck[_loc1_].numDepth);
      var newColor1 = new Color(arrDeck[_loc1_]);
      newColor1.setTransform(arrColorTransform[arrDeck[_loc1_].numLayer - 1]);
      arrDeck[_loc2_].swapDepths(arrDeck[_loc2_].numDepth);
      var newColor2 = new Color(arrDeck[_loc2_]);
      newColor2.setTransform(arrColorTransform[arrDeck[_loc2_].numLayer - 1]);
      _loc1_ = _loc1_ + 1;
   }
}
function fEndReshuffle()
{
   blnReshuffling = false;
   var _loc2_;
   var _loc1_;
   if(!g_blnRestoreGame)
   {
      _loc2_ = arrDeck.length;
      _loc1_ = 0;
      while(_loc1_ < _loc2_)
      {
         arrDeck[_loc1_]._visible = true;
         _loc1_ = _loc1_ + 1;
      }
      fCheckNoMoreMatches();
      if(blnAnimation)
      {
         mcTimer.startTimer();
      }
      g_blnPlayEnable = true;
   }
   g_blnStepExecute = true;
}
function fRemoveFromSet(a_Tile)
{
   var _loc3_ = a_Tile;
   var _loc2_ = arrSet[_loc3_.arrSet[0].x][_loc3_.arrSet[0].y];
   var _loc1_ = _loc2_.length - 1;
   while(_loc1_ >= 0)
   {
      if(_loc2_[_loc1_] == _loc3_)
      {
         _loc2_.splice(_loc1_,1);
         break;
      }
      _loc1_ = _loc1_ - 1;
   }
}
function fRemoveFromDeck(a_Tile)
{
   var _loc2_ = a_Tile;
   var _loc1_ = 0;
   while(_loc1_ < arrDeck.length)
   {
      if(arrDeck[_loc1_] == _loc2_)
      {
         arrDeck.splice(_loc1_,1);
         break;
      }
      _loc1_ = _loc1_ + 1;
   }
}
function fShowTileSelected(a_Tile, a_flag)
{
   var _loc1_ = a_Tile;
   if(_loc1_ != undefined)
   {
      if(a_flag)
      {
         _loc1_.select.removeMovieClip();
         _loc1_.attachMovie(strPrefix + "selected","select",3);
         _loc1_.select._alpha = 75;
      }
      else
      {
         _loc1_.select.removeMovieClip();
      }
   }
}
function fCheckIsTileFree(a_Tile)
{
   var _loc1_ = a_Tile;
   if(fIsTopFree(_loc1_))
   {
      if(fIsRightFree(_loc1_))
      {
         _loc1_.freeSide = "right";
         return true;
      }
      if(fIsLeftFree(_loc1_))
      {
         _loc1_.freeSide = "left";
         return true;
      }
      _loc1_.freeSide = "none";
      return false;
   }
   return false;
}
function fIsTopFree(a_Tile)
{
   var _loc3_ = a_Tile;
   if(_loc3_.freeTop)
   {
      return true;
   }
   var blnResult = true;
   var _loc2_ = arrSet[_loc3_.arrSet[0].x][_loc3_.arrSet[0].y];
   var _loc1_ = _loc2_.length - 1;
   while(_loc1_ >= 0)
   {
      if(_loc2_[_loc1_].numLayer > _loc3_.numLayer)
      {
         blnResult = false;
         break;
      }
      _loc1_ = _loc1_ - 1;
   }
   _loc3_.freeTop = blnResult;
   return blnResult;
}
function fIsRightFree(a_Tile)
{
   var _loc3_ = true;
   var _loc2_ = arrSet[a_Tile.arrSet[0].x + 1][a_Tile.arrSet[0].y];
   var _loc1_;
   if(_loc2_ != undefined)
   {
      _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc2_[_loc1_].numLayer >= a_Tile.numLayer)
         {
            _loc3_ = false;
            break;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   return _loc3_;
}
function fIsLeftFree(a_Tile)
{
   var _loc3_ = true;
   var _loc2_ = arrSet[a_Tile.arrSet[0].x - 1][a_Tile.arrSet[0].y];
   var _loc1_;
   if(_loc2_ != undefined)
   {
      _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc2_[_loc1_].numLayer >= a_Tile.numLayer)
         {
            _loc3_ = false;
            break;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   return _loc3_;
}
function fRemovingTiles()
{
   var _loc1_;
   if(arrRemoving.length != 0)
   {
      _loc1_ = arrRemoving.length - 1;
      while(_loc1_ >= 0)
      {
         if(arrRemoving[_loc1_].step > 4 || !blnAnimation || g_blnRestoreGame)
         {
            arrRemoving[_loc1_].removeMovieClip();
            arrRemoving.splice(_loc1_,1);
         }
         else
         {
            if(arrRemoving[_loc1_].freeSide == "right")
            {
               arrRemoving[_loc1_]._x += numStepX;
               arrRemoving[_loc1_]._y -= numStepY;
            }
            else if(arrRemoving[_loc1_].freeSide == "left")
            {
               arrRemoving[_loc1_]._x -= numStepX;
               arrRemoving[_loc1_]._y += numStepY;
            }
            else
            {
               arrRemoving[_loc1_]._alpha -= 20;
            }
            arrRemoving[_loc1_].step++;
            if(numStepY > 0)
            {
               arrRemoving[_loc1_].step++;
            }
         }
         _loc1_ = _loc1_ - 1;
      }
   }
}
function fChangeLayout()
{
   strPrefix = !blnLayout2d ? "" : "front ";
   fHideAllTiles();
   if(blnLayout2d)
   {
      mcGrid.gotoAndStop("2d");
      numStepX = 3;
      numStepY = 0;
      fArrangeTiles2D();
   }
   else
   {
      mcGrid.gotoAndStop("3d");
      numStepX = 3;
      numStepY = 1;
      fArrangeTiles3D();
   }
   var _loc1_ = 0;
   while(_loc1_ < arrDeck.length)
   {
      fChangeTileLayout(arrDeck[_loc1_]);
      _loc1_ = _loc1_ + 1;
   }
   fShowAllTiles();
}
function fChangeTileLayout(a_Tile)
{
   var _loc1_ = a_Tile;
   _loc1_.image.removeMovieClip();
   _loc1_.attachMovie(strPrefix + _loc1_.clipName,"image",1);
   if(_loc1_.image.animation != undefined)
   {
      _loc1_.image.animation.gotoAndStop(1);
   }
   _loc1_.button.removeMovieClip();
   _loc1_.attachMovie(strPrefix + "TileBtn","button",2);
   if(objFirstSelected == _loc1_)
   {
      fShowTileSelected(_loc1_,true);
   }
}
function fSendStepToServer(a_TileName1, a_TileName2)
{
   var _loc1_;
   var _loc2_;
   if(a_TileName1 != undefined && a_TileName2 != undefined)
   {
      _loc1_ = mcAvatar.getScore();
      _loc2_ = mcTimer.getTimer();
      g_fSendStep("<removetiles tile1=\"" + a_TileName1 + "\" tile2=\"" + a_TileName2 + "\" score=\"" + _loc1_ + "\" timer=\"" + _loc2_ + "\" />");
   }
}
function fCheckNoMoreMatches()
{
   var _loc3_;
   var _loc2_;
   var _loc1_;
   if(!blnReshuffling)
   {
      _loc3_ = arrDeck.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(fCheckIsTileFree(arrDeck[_loc2_]))
         {
            if(arrDeck[_loc2_].match == "wand")
            {
               return false;
            }
            _loc1_ = _loc3_ - 1;
            while(_loc1_ >= 0)
            {
               if(_loc2_ != _loc1_ && fCheckIsTileFree(arrDeck[_loc1_]))
               {
                  if(fCheckMatchForPair(arrDeck[_loc2_],arrDeck[_loc1_]))
                  {
                     return;
                  }
               }
               _loc1_ = _loc1_ - 1;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      mcMessage.gotoAndPlay("hide");
      if(!onMySecondLayout)
      {
         trace("PLAY AGAIN");
         fDealNewTileset();
         btnDealNew._alpha = 50;
         onMySecondLayout = true;
      }
      else
      {
         noMoreMatchesMsg.gotoAndPlay(1);
         noMoreMatches = new Sound(this);
         noMoreMatches.attachSound("puzzle_fail");
         noMoreMatches.start();
      }
   }
}
function fGameOver(a_reason)
{
   var _loc2_ = _parent;
   _loc2_.setScore(mcAvatar.numScore);
   _loc2_.gameOver(mcAvatar.numScore);
   var _loc1_;
   var _loc3_;
   if(!g_blnGameOver)
   {
      g_fSendStep("<hidetiles/>");
      _loc1_ = -1;
      if(mcAvatar.numLives <= 0)
      {
         _loc1_ = g_objUser.numUserId != g_objPlayer1.numUserId ? g_objPlayer1.numUserId : g_objPlayer2.numUserId;
      }
      else
      {
         var numScore1 = mcAvatar1.getScore();
         _loc3_ = mcAvatar2.getScore();
         if(numScore1 > _loc3_)
         {
            _loc1_ = g_objPlayer1.numUserId;
         }
         else if(numScore1 < _loc3_)
         {
            _loc1_ = g_objPlayer2.numUserId;
         }
      }
      trace("game over");
      _loc2_.setScore(mcAvatar.numScore);
      _loc2_.gameOver(mcAvatar.numScore);
      g_fGameOver(_loc1_,a_reason);
   }
}
function fShowMessage(a_msg, a_time)
{
   var _loc1_ = a_msg;
   if(!(_loc1_ == undefined || _loc1_ == ""))
   {
      mcMessage.gotoAndStop(1);
      mcMessage.txtMsg.text = _loc1_;
      mcMessage.txtMsg._y = (- mcMessage.txtMsg.textHeight) / 2;
      mcMessage.numDelay = a_time * 1000;
      mcMessage.gotoAndPlay("show");
   }
}
function fTimerWarning()
{
   sndTimerWarning.start();
   mcTimer.timerWarning = null;
}
function fRemoveNextTile()
{
   var _loc2_;
   var _loc1_;
   if(arrDeck.length == 0)
   {
      this.onEnterFrame = function()
      {
         fRemovingTiles();
      };
   }
   else
   {
      _loc2_ = g_fGetRandomValue(arrDeck.length);
      _loc1_ = arrDeck[_loc2_];
      fRemoveFromSet(_loc1_);
      arrDeck.splice(_loc2_,1);
      _loc1_.step = 0;
      arrRemoving.push(_loc1_);
   }
}
function fStartTimer()
{
   clearInterval(numStartTimerInt);
   g_blnPlayEnable = true;
   mcTimer.startTimer();
}
function fDealNewTileset()
{
   mcTimer.stopTimer();
   if(!g_blnRestoreGame and !alreadyHitIt and !onMySecondLayout)
   {
      numStartTimerInt = setInterval(fStartTimer,2000);
      g_fSendStep("<newdeal timer=\"" + mcTimer.getTimer() + "\"/>");
      varText = _parent.getMessage("mg_fj3");
      fShowMessage(varText,2);
   }
   if(alreadyHitIt or onMySecondLayout)
   {
      gamePause(false);
      trace("on second layout nothing should happen");
   }
   else
   {
      trace("re- laying out tiles");
      onMySecondLayout = true;
      fNextTileSet();
   }
}
function fNextTileSet()
{
   arrRemoving = new Array();
   objFirstSelected = null;
   fCreateTiles();
   fInitAllTiles();
   fSuffleTiles();
   fInitSetArray();
   fDecodeTilesSet(arrSets[0]);
   if(!g_blnRestoreGame)
   {
      fChangeLayout();
   }
   arrSets.splice(0,1);
   if(arrSets.length == 0)
   {
      btnDealNew._visible = false;
   }
}
_quality = "BEST";
this.onEnterFrame = function()
{
   fRemovingTiles();
};
