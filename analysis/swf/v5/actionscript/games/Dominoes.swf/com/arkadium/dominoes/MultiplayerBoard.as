package com.arkadium.dominoes
{
   import com.arkadium.dominoes.audio.Sounds;
   import com.arkadium.dominoes.bone.BasicBone;
   import com.arkadium.dominoes.bone.TableBone;
   import com.arkadium.dominoes.bone.iBone;
   import com.arkadium.dominoes.common.DominoeTimer;
   import flash.events.Event;
   
   public class MultiplayerBoard extends Board
   {
      
      public static const HIGHLIGHTER_CLICK:String = "onHighlighterClick";
      
      public function MultiplayerBoard()
      {
         super();
         _sprCursor.visible = false;
      }
      
      public function showOppTiles($arrTiles:Array) : void
      {
         _sprCpuBonesHolder.setPips($arrTiles);
      }
      
      public function dealPlayerBones($arrBones:Array) : void
      {
         for(var i:int = 0; i < $arrBones.length; i++)
         {
            this.addPlayerBone($arrBones[i]);
         }
         _sprMyBonesHolder.highlightSuitableBones(_sprTable.tableStateBone);
      }
      
      override protected function addScoreOnFreeHand() : void
      {
      }
      
      override protected function onBoneClick(e:Event = null) : void
      {
         _sprTable.checkAbbleToMove(currentBonesHolder.selectedBone);
      }
      
      private function addPlayerBone($boneId:int) : void
      {
         Trace.game("addPlayerBone");
         _sprMyBonesHolder.addBone(_sprStack.getBone($boneId));
      }
      
      public function endLevel($arrBones:Array) : void
      {
         var isDraw:Boolean = false;
         if($arrBones.length == 0 && !_sprMyBonesHolder.isEmpty)
         {
            isDraw = true;
         }
         _timer.reset();
         this.addScoreOnEndLevel($arrBones);
         _sprStack.startNewLevel();
         _sprTable.startNewLevel();
         _sprCpuBonesHolder.clearMe();
         _sprMyBonesHolder.clearMe();
         Sounds.instance.gameEnd();
         dispatchEvent(new MessageEvent(MESSAGE,isDraw ? "draw" : ""));
      }
      
      public function get oppScore() : int
      {
         return int(_p2Score.text);
      }
      
      private function addCPUBone() : void
      {
         _sprStack.getBone();
         _sprCpuBonesHolder.addBone(new BasicBone(0,0,{"index":-1}));
      }
      
      override protected function switchMove($blnSwitch:Boolean = true, $blnAddScore:Boolean = true) : void
      {
         if($blnAddScore)
         {
            addScore();
         }
         if($blnSwitch)
         {
            isPlayerStep = !isPlayerStep;
         }
         dispatchEvent(new MessageEvent(MESSAGE,isPlayerStep ? "your move" : "your opponent\'s move"));
         _timer.startCount(isPlayerStep);
      }
      
      override protected function onHighlighterClick(e:Event = null) : void
      {
         Trace.game("onHighlighterClick",_sprTable.isLeftHighlighted);
         dispatchEvent(new ObjectEvent(HIGHLIGHTER_CLICK,{
            "bone":currentBonesHolder.selectedBone,
            "isleft":_sprTable.isLeftHighlighted,
            "index":currentBonesHolder.selectedBone.index
         }));
         _lifesCounter.resetMyLifes();
         _sprTable.checkAbbleToMove(null);
      }
      
      public function loseLife($isUser:Boolean) : void
      {
         _lifesCounter.loseLife($isUser);
      }
      
      public function hideLetters() : void
      {
         _sprTable.hideLetters();
      }
      
      override protected function startGame() : void
      {
      }
      
      public function moveBone($boneId:int, $side:int) : void
      {
         var bone:iBone = null;
         _sprTable.isLeftHighlighted = Boolean($side);
         if(!isPlayerStep)
         {
            bone = _sprCpuBonesHolder.getBone(_sprCpuBonesHolder.randomBone);
         }
         else
         {
            bone = _sprMyBonesHolder.selectedBone;
         }
         bone.pipA = Stack.getBoneObjectById($boneId).a;
         bone.pipB = Stack.getBoneObjectById($boneId).b;
         bone = _sprTable.addBone(bone,{"reference":(isPlayerStep ? mcMyBone : mcOpponentBone)});
         if(isPlayerStep)
         {
            _sprMyBonesHolder.getBone(_sprMyBonesHolder.selectedBone);
         }
         _sprTable.checkAbbleToMove(null);
         if(currentBonesHolder == _sprMyBonesHolder)
         {
            _lifesCounter.resetMyLifes();
         }
         if(currentBonesHolder != _sprMyBonesHolder)
         {
            _lifesCounter.resetOppLifes();
         }
      }
      
      public function dealInitialBones($time:int, $arrBones:Array) : void
      {
         _sprStack.formBones();
         for(var i:int = 0; i < $arrBones.length; i++)
         {
            this.addPlayerBone($arrBones[i]);
            this.addCPUBone();
         }
         _sprMyBonesHolder.weightyBone.highlight(true);
         _timer = new DominoeTimer(_p1Timer,_p2Timer,{"stepTime":$time});
         _sprTable.addEventListener(TableBone.BONE_REACHED_PLACE,this.onBoneReachedPlace);
      }
      
      private function onBoneReachedPlace(e:Event) : void
      {
         dispatchEvent(new Event(TableBone.BONE_REACHED_PLACE));
         _sprMyBonesHolder.highlightSuitableBones(null);
         _sprTable.checkAbbleToMove(null);
         addScore();
         _sprTable.addScoreAnimation();
      }
      
      private function addScoreOnEndLevel($arrBones:Array) : void
      {
         Trace.game("addScoreOnEndLevel" + $arrBones + " ");
         var oppScore:int = 0;
         var counter:int = 0;
         var i:int = 0;
         while(i < $arrBones.length)
         {
            oppScore += Stack.getBoneObjectById($arrBones[i]).a + Stack.getBoneObjectById($arrBones[i]).b;
            i++;
         }
         counter = int(_p1Score.text);
         counter += oppScore;
         if(_level == 3)
         {
            counter += oppScore;
         }
         if(_sprMyBonesHolder.isEmpty)
         {
            counter += _sprStack.score;
         }
         if(_level == 3 && _sprMyBonesHolder.isEmpty)
         {
            counter += _sprStack.score;
         }
         _p1Score.text = String(counter);
         if(_sprMyBonesHolder.isEmpty)
         {
            return;
         }
         counter = int(_p2Score.text);
         Trace.game("counter = int(_p2Score.text) " + counter);
         counter += _sprMyBonesHolder.score;
         Trace.game("counter += _sprMyBonesHolder.score " + counter);
         if(_level == 3)
         {
            counter += _sprMyBonesHolder.score;
         }
         if(oppScore == 0)
         {
            counter += _sprStack.score;
         }
         Trace.game("counter += _sprStack.score " + counter);
         if(_level == 3 && oppScore == 0)
         {
            counter += _sprStack.score;
         }
         _p2Score.text = String(counter);
      }
      
      public function dealCPUBones($numBones:int) : void
      {
         for(var i:int = 0; i < $numBones; i++)
         {
            this.addCPUBone();
         }
      }
      
      override protected function addScoreOnFreeStack() : void
      {
      }
      
      public function newTurn($player:Boolean, $arrBones:Array) : void
      {
         var i:int = 0;
         isPlayerStep = $player;
         dispatchEvent(new MessageEvent(MESSAGE,isPlayerStep ? "your move" : "your opponent\'s move"));
         if($arrBones)
         {
            for(i = 0; i < $arrBones.length; i++)
            {
               this.addPlayerBone($arrBones[i]);
            }
         }
         if(isPlayerStep)
         {
            _sprMyBonesHolder.highlightSuitableBones(_sprTable.tableStateBone);
         }
         else
         {
            _sprMyBonesHolder.highlightSuitableBones(null);
         }
         _timer.startCount(isPlayerStep);
      }
      
      public function get myScore() : int
      {
         return int(_p1Score.text);
      }
   }
}

