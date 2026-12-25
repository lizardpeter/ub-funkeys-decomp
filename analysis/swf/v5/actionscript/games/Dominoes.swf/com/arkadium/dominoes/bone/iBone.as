package com.arkadium.dominoes.bone
{
   import flash.events.IEventDispatcher;
   
   public interface iBone extends IEventDispatcher
   {
      
      function hide() : void;
      
      function set rotation(param1:Number) : void;
      
      function get rotation() : Number;
      
      function get pipA() : int;
      
      function get pipB() : int;
      
      function get index() : int;
      
      function set pipA(param1:int) : void;
      
      function unselect() : void;
      
      function set pipB(param1:int) : void;
      
      function get isPair() : Boolean;
      
      function tween() : void;
      
      function toString() : String;
      
      function set x(param1:Number) : void;
      
      function get value() : int;
      
      function set y(param1:Number) : void;
      
      function set index(param1:int) : void;
      
      function highlight(param1:Boolean) : iBone;
      
      function isCross(param1:iBone) : Boolean;
      
      function get x() : Number;
      
      function get y() : Number;
      
      function get z() : Number;
      
      function set z(param1:Number) : void;
      
      function select() : void;
      
      function show() : void;
      
      function set direction(param1:String) : void;
      
      function get direction() : String;
   }
}

