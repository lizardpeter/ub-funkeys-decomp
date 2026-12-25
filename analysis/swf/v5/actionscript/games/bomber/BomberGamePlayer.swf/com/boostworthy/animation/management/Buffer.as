package com.boostworthy.animation.management
{
   import com.boostworthy.animation.management.types.abstract.IAnimation;
   import com.boostworthy.animation.rendering.IRenderable;
   import com.boostworthy.collections.ICollection;
   import com.boostworthy.collections.Queue;
   import com.boostworthy.collections.iterators.IIterator;
   import com.boostworthy.collections.iterators.IteratorType;
   import com.boostworthy.core.IDisposable;
   import com.boostworthy.events.AnimationEvent;
   import flash.events.EventDispatcher;
   
   public class Buffer extends EventDispatcher implements ICollection, IDisposable, IRenderable
   {
      
      protected var m_objQueue:Queue;
      
      public function Buffer()
      {
         super();
         init();
      }
      
      public function add(param1:IAnimation) : void
      {
         m_objQueue.addElement(param1);
      }
      
      public function remove(param1:IAnimation) : void
      {
         var _loc3_:IAnimation = null;
         var _loc2_:IIterator = getIterator();
         while(_loc2_.hasNext())
         {
            _loc3_ = _loc2_.next() as IAnimation;
            if(_loc3_ === param1)
            {
               removeElement(_loc3_);
               break;
            }
         }
      }
      
      public function get length() : uint
      {
         return m_objQueue.length;
      }
      
      protected function removeElement(param1:IAnimation) : void
      {
         dispatchEvent(new AnimationEvent(AnimationEvent.STOP,param1.target,param1.property));
         m_objQueue.removeElement(param1);
      }
      
      public function getIterator(param1:uint = 2) : IIterator
      {
         return m_objQueue.getIterator(param1);
      }
      
      public function removeByTarget(param1:Object) : void
      {
         var _loc3_:IAnimation = null;
         var _loc2_:IIterator = getIterator(IteratorType.ARRAY_REVERSE);
         while(_loc2_.hasNext())
         {
            _loc3_ = _loc2_.next() as IAnimation;
            if(_loc3_.target === param1)
            {
               removeElement(_loc3_);
            }
         }
      }
      
      public function clear() : void
      {
         var _loc2_:IAnimation = null;
         var _loc1_:IIterator = getIterator();
         while(_loc1_.hasNext())
         {
            _loc2_ = _loc1_.next() as IAnimation;
            dispatchEvent(new AnimationEvent(AnimationEvent.STOP,_loc2_.target,_loc2_.property));
         }
         m_objQueue.dispose();
      }
      
      public function removeByProperty(param1:Object, param2:String) : void
      {
         var _loc4_:IAnimation = null;
         var _loc3_:IIterator = getIterator();
         while(_loc3_.hasNext())
         {
            _loc4_ = _loc3_.next() as IAnimation;
            if(_loc4_.target === param1 && _loc4_.property == param2)
            {
               removeElement(_loc4_);
               break;
            }
         }
      }
      
      public function render() : Boolean
      {
         var _loc2_:IAnimation = null;
         var _loc1_:IIterator = getIterator();
         while(_loc1_.hasNext())
         {
            _loc2_ = _loc1_.next() as IAnimation;
            dispatchEvent(new AnimationEvent(AnimationEvent.CHANGE,_loc2_.target,_loc2_.property));
            if(!_loc2_.render())
            {
               dispatchEvent(new AnimationEvent(AnimationEvent.FINISH,_loc2_.target,_loc2_.property));
               m_objQueue.removeElement(_loc2_);
            }
         }
         return true;
      }
      
      protected function init() : void
      {
         m_objQueue = new Queue();
      }
      
      public function dispose() : void
      {
         clear();
         m_objQueue = null;
      }
   }
}

