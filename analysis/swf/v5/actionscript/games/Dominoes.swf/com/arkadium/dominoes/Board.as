package com.arkadium.dominoes
{
   import com.arkadium.dominoes.audio.Sounds;
   import com.arkadium.dominoes.bone.BasicBone;
   import com.arkadium.dominoes.bone.CpuBonesHolder;
   import com.arkadium.dominoes.bone.PlayerBonesHolder;
   import com.arkadium.dominoes.bone.iBonesHolder;
   import com.arkadium.dominoes.common.DominoeTimer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class Board extends Sprite
   {
      
      public static const MESSAGE:String = "message";
      
      public static const SUBSTRACT_STACK_POINTS:int = 5;
      
      public static var SCORE_MULTIPILER:int = 1;
      
      public static var ABBLE_TO_PRESS:Boolean = false;
      
      protected var _level:int;
      
      protected var _sprCpuBonesHolder:CpuBonesHolder;
      
      protected var _p1Score:TextField;
      
      protected var _sprMyBonesHolder:PlayerBonesHolder;
      
      protected var _p2Score:TextField;
      
      protected var _sprStack:Stack;
      
      private var _sprBackground:mcBackground;
      
      protected var _p1Timer:TextField;
      
      protected var _timer:DominoeTimer;
      
      protected var _idTimeout:int;
      
      private var _sprForeground:mcForeground;
      
      protected var _lifesCounter:LifesCounter;
      
      protected var _sprCursor:mcCursor;
      
      protected var _isPlayerStep:Boolean;
      
      protected var _sprTable:Table;
      
      protected var _p2Timer:TextField;
      
      public function Board()
      {
         super();
         this._sprBackground = new mcBackground();
         this._sprForeground = new mcForeground();
         this._sprCursor = new mcCursor();
         this._sprStack = new Stack();
         this._sprTable = new Table();
         this._sprMyBonesHolder = new PlayerBonesHolder();
         this._sprCpuBonesHolder = new CpuBonesHolder(null,this._sprCursor);
         this._p1Timer = this._sprForeground.p1Timer;
         this._p1Score = this._sprForeground.p1Score;
         this._p2Timer = this._sprForeground.p2Timer;
         this._p2Score = this._sprForeground.p2Score;
         this._sprStack.x = this._sprStack.startX;
         this._sprStack.y = this._sprStack.startY;
         addChild(this._sprBackground);
         addChild(this._sprTable);
         addChild(this._sprForeground);
         addChild(this._sprStack);
         addChild(this._sprCpuBonesHolder);
         addChild(this._sprMyBonesHolder);
         this._sprForeground.mouseEnabled = false;
         this._sprMyBonesHolder.addEventListener(BasicBone.CLICK,this.onBoneClick);
         this._sprCpuBonesHolder.addEventListener(CpuBonesHolder.CURSOR_REACHED_BONE,this.onCpuChooseBone);
         this._sprCpuBonesHolder.addEventListener(CpuBonesHolder.CURSOR_REACHED_HIGHLIGHTER,this.onCpuChooseHighlighter);
         this._sprStack.addEventListener(Stack.STACK_IS_EMPTY,this.onEmptyStack);
         this._sprTable.addEventListener(Table.LEFT_HIGHLIGHTER_CLICK,this.onHighlighterClick);
         this._sprTable.addEventListener(Table.RIGHT_HIGHLIGHTER_CLICK,this.onHighlighterClick);
         this._lifesCounter = new LifesCounter(this._sprForeground.mcMyLives,this._sprForeground.mcOppLives);
         addChild(this._sprCursor);
         this.level = 1;
         this.startGame();
      }
      
      protected function onCpuChooseHighlighter(e:Event) : void
      {
         this._sprTable.forceHighLighterClick();
      }
      
      public function get currentBonesHolder() : iBonesHolder
      {
         return this.isPlayerStep ? this._sprMyBonesHolder : this._sprCpuBonesHolder;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(value:int) : void
      {
         this._level = value;
         if(this._level == 3)
         {
            SCORE_MULTIPILER = 2;
         }
      }
      
      protected function onBoneClick(e:Event = null) : void
      {
         this._sprTable.checkAbbleToMove(this.currentBonesHolder.selectedBone);
      }
      
      public function get isPlayerStep() : Boolean
      {
         return this._isPlayerStep;
      }
      
      private function substractScore() : void
      {
         this.currentScoreTextField.text = String(int(this.currentScoreTextField.text) - SUBSTRACT_STACK_POINTS);
         if(int(this.currentScoreTextField.text) < 0)
         {
            this.currentScoreTextField.text = "0";
         }
      }
      
      protected function onCpuChooseBone(e:Event) : void
      {
         this.onBoneClick();
         this._sprCpuBonesHolder.forceTableHighlighterClick(this._sprTable.availableHighlighter);
      }
      
      protected function switchMove($blnSwitch:Boolean = true, $blnAddScore:Boolean = true) : void
      {
         if(this.currentBonesHolder.isEmpty)
         {
            this.endLevel();
            this.addScoreOnFreeHand();
            this.addScore();
            return;
         }
         if($blnAddScore)
         {
            this.currentBonesHolder.alreadyMoved = true;
            if(this.isPlayerStep)
            {
               this._lifesCounter.resetMyLifes();
            }
            this.addScore();
         }
         if($blnSwitch)
         {
            this.isPlayerStep = !this.isPlayerStep;
         }
         while(!this.currentBonesHolder.highlightSuitableBones(this._sprTable.tableStateBone) && !this._sprStack.empty)
         {
            this.currentBonesHolder.addBone(this._sprStack.dealBone());
         }
         if(!this.currentBonesHolder.highlightSuitableBones(this._sprTable.tableStateBone))
         {
            if(this.inactiveBonesHolder.highlightSuitableBones(this._sprTable.tableStateBone))
            {
               this.switchMove(true,false);
            }
            else
            {
               this.endLevel();
               if(this._level != 3)
               {
                  dispatchEvent(new MessageEvent(MESSAGE," draw "));
               }
               this.addScoreOnFreeStack();
            }
            return;
         }
         if(!this.isPlayerStep && this.currentBonesHolder.highlightSuitableBones(this._sprTable.tableStateBone))
         {
            this._sprCpuBonesHolder.forceBoneClick();
         }
         this.inactiveBonesHolder.highlightSuitableBones(null);
         dispatchEvent(new MessageEvent(MESSAGE,this.isPlayerStep ? "your move" : "your opponent\'s move"));
         Sounds.instance.yourTurn();
         this._timer.startCount(this.isPlayerStep);
      }
      
      protected function onHighlighterClick(e:Event = null) : void
      {
         this._sprTable.addBone(this.currentBonesHolder.getBone(this.currentBonesHolder.selectedBone),{
            "reference":this.currentBonesHolder.reference,
            "isLeft":this._sprTable.isLeftHighlighted,
            "index":this.currentBonesHolder.selectedBone.index
         });
         this._sprStack.lock = this.currentBonesHolder.highlightSuitableBones(this._sprTable.tableStateBone);
         this._sprTable.checkAbbleToMove(null);
         this.currentBonesHolder.highlightSuitableBones(null);
         setTimeout(this.switchMove,1000);
      }
      
      protected function addScoreOnFreeStack() : void
      {
         var counter:int = 0;
         if(!Main.IS_SINGLE)
         {
            return;
         }
         counter = int(this._p1Score.text);
         trace("da",counter);
         counter += this._sprCpuBonesHolder.score;
         trace("da",counter);
         trace("da",counter);
         this._p1Score.text = String(counter);
         counter = int(this._p2Score.text);
         trace("da",counter);
         counter += this._sprMyBonesHolder.score;
         trace("da",counter);
         trace("da",counter);
         this._p2Score.text = String(counter);
         trace("addScore on Free Stack  ",this._sprMyBonesHolder.score,this._sprCpuBonesHolder.score,counter);
      }
      
      public function set isPlayerStep($value:Boolean) : void
      {
         this._isPlayerStep = $value;
         ABBLE_TO_PRESS = $value;
      }
      
      public function get currentScoreTextField() : TextField
      {
         return this.isPlayerStep ? this._p1Score : this._p2Score;
      }
      
      private function reportEndLevel() : void
      {
         clearTimeout(this._idTimeout);
         ++this.level;
         if(this._level < 4)
         {
            this.startNewLevel();
         }
         else if(Main.IS_SINGLE)
         {
            dispatchEvent(new GameEvent(GameEvent.GAME_OVER,{"score":this._p1Score.text}));
         }
      }
      
      protected function addScoreOnFreeHand() : void
      {
         var counter:int = 0;
         if(!Main.IS_SINGLE)
         {
            return;
         }
         if(this._sprMyBonesHolder.isEmpty)
         {
            counter = int(this._p1Score.text);
            trace("counter = int(_p1Score.text)",counter);
            counter += this._sprCpuBonesHolder.score;
            if(this._level == 3)
            {
               counter += this._sprCpuBonesHolder.score;
            }
            trace("counter += _sprCpuBonesHolder.score",counter);
            counter += this._sprStack.score;
            if(this._level == 3)
            {
               counter += this._sprStack.score;
            }
            trace("counter += _sprStack.score;",counter);
            this._p1Score.text = String(counter);
         }
         else
         {
            counter = int(this._p2Score.text);
            trace("counter = int(_p2Score.text);",counter);
            counter += this._sprMyBonesHolder.score;
            if(this._level == 3)
            {
               counter += this._sprMyBonesHolder.score;
            }
            trace("counter += _sprMyBonesHolder.score;",counter);
            counter += this._sprStack.score;
            if(this._level == 3)
            {
               counter += this._sprStack.score;
            }
            trace("counter += _sprStack.score;",counter);
            this._p2Score.text = String(counter);
         }
         trace("addScore on FreeHand  ",this._sprMyBonesHolder.score,this._sprCpuBonesHolder.score);
      }
      
      private function startNewLevel() : void
      {
         this._sprStack.startNewLevel();
         this._sprTable.startNewLevel();
         this._sprCpuBonesHolder.clearMe();
         this._sprMyBonesHolder.clearMe();
         this.startGame();
      }
      
      public function get inactiveBonesHolder() : iBonesHolder
      {
         return !this.isPlayerStep ? this._sprMyBonesHolder : this._sprCpuBonesHolder;
      }
      
      protected function onTimeIsUp(e:Event) : void
      {
         this._lifesCounter.loseLife(this.currentBonesHolder == this._sprMyBonesHolder);
         if(Main.IS_SINGLE && this._lifesCounter.isDied)
         {
            dispatchEvent(new GameEvent(GameEvent.GAME_OVER,{"score":this._p1Score.text}));
         }
         else
         {
            this.switchMove(true,false);
         }
      }
      
      private function endLevel() : void
      {
         trace("  endLevel  ");
         this._sprCpuBonesHolder.showTiles();
         setTimeout(this.reportEndLevel,2500);
         Sounds.instance.gameEnd();
         this._timer.reset();
         if(this._level != 3)
         {
            this._idTimeout = setTimeout(this._sprTable.playEndRoundAnimation,1000);
         }
         if(this._level != 3)
         {
            dispatchEvent(new MessageEvent(MESSAGE,"round " + String(int(this._level + 1))));
         }
      }
      
      protected function addScore() : void
      {
         var value:int = this._sprTable.tableStateBone.pipA + this._sprTable.tableStateBone.pipB;
         if(this._level == 3)
         {
            value *= 2;
         }
         this.currentScoreTextField.text = String(int(this.currentScoreTextField.text) + value);
      }
      
      public function get leaderBonesHolder() : iBonesHolder
      {
         if(this._sprMyBonesHolder.score > this._sprCpuBonesHolder.score)
         {
            return this._sprMyBonesHolder;
         }
         return this._sprCpuBonesHolder;
      }
      
      protected function startGame() : void
      {
         if(!Main.IS_SINGLE)
         {
            return;
         }
         dispatchEvent(new MessageEvent(MESSAGE,this.isPlayerStep ? "your move" : "your opponent\'s move"));
         this._sprCursor.x = 700;
         this._sprCursor.y = 500;
         this._timer = new DominoeTimer(this._p1Timer,this._p2Timer,{"stepTime":60});
         if(!this._timer.hasEventListener(DominoeTimer.TIME_IS_UP))
         {
            this._timer.addEventListener(DominoeTimer.TIME_IS_UP,this.onTimeIsUp);
         }
         this._sprStack.shuffle();
         this._sprStack.formBones();
         for(var i:int = 0; i < 7; i++)
         {
            this._sprMyBonesHolder.addBone(this._sprStack.dealBone(i / 10));
            this._sprCpuBonesHolder.addBone(this._sprStack.dealBone(i / 10));
         }
         this.isPlayerStep = this._sprMyBonesHolder.weightyBone.value > this._sprCpuBonesHolder.weightyBone.value;
         this.currentBonesHolder.highlightSuitableBones(this._sprTable.tableStateBone);
         this._timer.startCount(this.isPlayerStep);
         this.switchMove(false,false);
         Sounds.instance.gameStart();
      }
      
      protected function onEmptyStack(e:Event) : void
      {
      }
      
      public function get loserBonesHolder() : iBonesHolder
      {
         if(this._sprMyBonesHolder.score > this._sprCpuBonesHolder.score)
         {
            return this._sprCpuBonesHolder;
         }
         return this._sprMyBonesHolder;
      }
   }
}

