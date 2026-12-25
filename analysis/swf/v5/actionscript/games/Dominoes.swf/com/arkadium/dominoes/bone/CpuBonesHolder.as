package com.arkadium.dominoes.bone
{
   import com.arkadium.dominoes.Board;
   import com.arkadium.dominoes.MessagePanel;
   import com.arkadium.dominoes.Table;
   import com.arkadium.dominoes.audio.Sounds;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.geom.Point;
   import gs.TweenMax;
   import org.papervision3d.objects.primitives.Cube;
   
   public class CpuBonesHolder extends BonesHolder
   {
      
      public static const CURSOR_REACHED_BONE:String = "cursorReachedBone";
      
      public static const CURSOR_REACHED_HIGHLIGHTER:String = "cursorReachedHighlighter";
      
      private var _sprCursor:mcCursor;
      
      private var _message:MessagePanel;
      
      public function CpuBonesHolder($arrBones:Array = null, $sprCursor:mcCursor = null)
      {
         super();
         _reference = mcOpponentBone;
         this._sprCursor = $sprCursor;
         scaleX = -1;
         x = 645;
         y = 550;
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function onCursorReachedBone() : void
      {
         Sounds.instance.clickBone();
         _selectedBone = randomAcceptableBone;
         dispatchEvent(new Event(CURSOR_REACHED_BONE));
      }
      
      private function onAddedToStage(e:Event) : void
      {
         this._message = new MessagePanel(parent as DisplayObjectContainer);
         this._message.x = 200;
         this._message.y = 200;
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function onCursorReachedHighlighter() : void
      {
         Sounds.instance.clickBone();
         dispatchEvent(new Event(CURSOR_REACHED_HIGHLIGHTER));
      }
      
      override protected function onBoneClick(e:Event) : void
      {
      }
      
      override public function showTiles() : void
      {
         super.showTiles();
         var oppScore:int = 0;
         var counter:int = 0;
         oppScore = score;
         oppScore *= Board.SCORE_MULTIPILER;
         trace("showTiles " + oppScore,_arrBones.length);
         if(oppScore != 0)
         {
            this._message.show("+ " + oppScore + "points",{
               "x":650,
               "y":470,
               "delay":1.5
            });
         }
      }
      
      public function forceTableHighlighterClick($sprHighlighter:Cube) : void
      {
         $sprHighlighter.calculateScreenCoords(Table.camera3D);
         var numRandSpeed:Number = 0.5 + Math.random();
         var numRandDelay:Number = 0.5 + Math.random() / 4;
         TweenMax.to(this._sprCursor,numRandSpeed,{
            "delay":numRandDelay,
            "x":400 + $sprHighlighter.screen.x + Math.random() * 5,
            "y":300 + $sprHighlighter.screen.y + Math.random() * 5,
            "onComplete":this.onCursorReachedHighlighter
         });
         TweenMax.to(this._sprCursor,numRandSpeed,{
            "delay":numRandDelay + numRandSpeed,
            "x":600 + 100 * Math.random(),
            "y":500 + 50 * Math.random()
         });
      }
      
      override public function addBone($bone:iBone) : void
      {
         if($bone == null)
         {
            return;
         }
         var bone:BasicBone = new BasicBone($bone.pipA,$bone.pipB,{"index":$bone.index});
         bone.x = _arrBones.length * DISTANCE_BETWEEN_BONES;
         super.addBone(bone);
         bone.setSprite(_reference);
         addChild(bone);
      }
      
      public function forceBoneClick() : void
      {
         var point:Point = new Point(0,0);
         var o:Object = (randomAcceptableBone as DisplayObject).localToGlobal(point);
         TweenMax.to(this._sprCursor,1,{
            "delay":0.5 + Math.random() / 4,
            "x":o.x + Math.random() * 10 - 5,
            "y":y + Math.random() * 10,
            "onComplete":this.onCursorReachedBone
         });
      }
   }
}

