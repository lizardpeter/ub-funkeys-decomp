package com.arkadium.dominoes.bone
{
   public interface iBonesHolder
   {
      
      function highlightSuitableBones(param1:iBone) : Boolean;
      
      function get isEmpty() : Boolean;
      
      function get weightyBone() : iBone;
      
      function get randomBone() : iBone;
      
      function showTiles() : void;
      
      function get randomAcceptableBone() : iBone;
      
      function get reference() : *;
      
      function addBone(param1:iBone) : void;
      
      function get score() : int;
      
      function highlight(param1:iBone) : iBone;
      
      function set alreadyMoved(param1:Boolean) : void;
      
      function getBone(param1:iBone) : iBone;
      
      function get alreadyMoved() : Boolean;
      
      function setPips(param1:Array) : void;
      
      function get selectedBone() : iBone;
   }
}

