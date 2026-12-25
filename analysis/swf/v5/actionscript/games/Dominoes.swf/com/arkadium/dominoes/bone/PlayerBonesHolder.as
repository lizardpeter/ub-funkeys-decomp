package com.arkadium.dominoes.bone
{
   public class PlayerBonesHolder extends BonesHolder
   {
      
      public function PlayerBonesHolder($arrBones:Array = null)
      {
         super();
         _reference = mcMyBone;
         x = 150;
         y = 550;
      }
      
      override public function addBone($bone:iBone) : void
      {
         if($bone == null)
         {
            return;
         }
         Trace.game("PlayerBonesHolder :: addBone " + $bone.pipA + "  " + $bone.pipB);
         var bone:BasicBone = new BasicBone($bone.pipA,$bone.pipB,{"index":$bone.index});
         bone.x = _arrBones.length * DISTANCE_BETWEEN_BONES;
         super.addBone(bone);
         bone.setSprite(_reference);
         bone.show();
         addChild(bone);
      }
   }
}

