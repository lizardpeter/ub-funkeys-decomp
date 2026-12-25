package org.papervision3d.core.utils
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.proto.MaterialObject3D;
   import org.papervision3d.core.render.data.RenderHitData;
   import org.papervision3d.core.utils.virtualmouse.IVirtualMouseEvent;
   import org.papervision3d.core.utils.virtualmouse.VirtualMouse;
   import org.papervision3d.events.InteractiveScene3DEvent;
   import org.papervision3d.materials.MovieMaterial;
   import org.papervision3d.objects.DisplayObject3D;
   import org.papervision3d.view.Viewport3D;
   
   public class InteractiveSceneManager extends EventDispatcher
   {
      
      public static var MOUSE_IS_DOWN:Boolean = false;
      
      public var currentMaterial:MaterialObject3D;
      
      public var container:Sprite;
      
      public var currentMousePos:Point = new Point();
      
      public var debug:Boolean = false;
      
      public var mouse3D:Mouse3D = new Mouse3D();
      
      public var enableOverOut:Boolean = true;
      
      public var currentDisplayObject3D:DisplayObject3D;
      
      public var _viewportRendered:Boolean = false;
      
      public var virtualMouse:VirtualMouse = new VirtualMouse();
      
      public var lastMousePos:Point = new Point();
      
      public var viewport:Viewport3D;
      
      public var renderHitData:RenderHitData;
      
      public var currentMouseDO3D:DisplayObject3D = null;
      
      public function InteractiveSceneManager(viewport:Viewport3D)
      {
         super();
         this.viewport = viewport;
         this.container = viewport.containerSprite;
         init();
      }
      
      protected function handleMouseClick(e:MouseEvent) : void
      {
         if(e is IVirtualMouseEvent)
         {
            return;
         }
         if(Boolean(renderHitData) && renderHitData.hasHit)
         {
            dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_CLICK,currentDisplayObject3D);
         }
      }
      
      protected function handleEnterFrame(e:Event) : void
      {
         var mat:MovieMaterial = null;
         var mousemoved:Boolean = hasMouseMoved();
         if(mousemoved || _viewportRendered)
         {
            updateRenderHitData();
            _viewportRendered = false;
            if(e is IVirtualMouseEvent)
            {
               return;
            }
            if(Boolean(virtualMouse) && Boolean(renderHitData))
            {
               mat = currentMaterial as MovieMaterial;
               if(mat)
               {
                  virtualMouse.container = mat.movie as Sprite;
               }
               if(virtualMouse.container)
               {
                  virtualMouse.setLocation(renderHitData.u,renderHitData.v);
               }
               if(Boolean(Mouse3D.enabled) && Boolean(renderHitData) && renderHitData.hasHit)
               {
                  mouse3D.updatePosition(renderHitData);
               }
               dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_MOVE,currentDisplayObject3D);
            }
            else if(Boolean(renderHitData) && renderHitData.hasHit)
            {
               dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_MOVE,currentDisplayObject3D);
            }
         }
         lastMousePos.x = currentMousePos.x;
         lastMousePos.y = currentMousePos.y;
      }
      
      public function updateAfterRender() : void
      {
         _viewportRendered = true;
      }
      
      public function initListeners() : void
      {
         if(viewport.interactive)
         {
            container.addEventListener(MouseEvent.MOUSE_DOWN,handleMousePress,false,0,true);
            container.addEventListener(MouseEvent.MOUSE_UP,handleMouseRelease,false,0,true);
            container.addEventListener(MouseEvent.CLICK,handleMouseClick,false,0,true);
            container.addEventListener(MouseEvent.DOUBLE_CLICK,handleMouseDoubleClick,false,0,true);
            container.stage.addEventListener(Event.ENTER_FRAME,handleEnterFrame,false,0,true);
         }
      }
      
      protected function initVirtualMouse() : void
      {
         virtualMouse.stage = container.stage;
         virtualMouse.container = container;
      }
      
      protected function handleMouseOver(DO3D:DisplayObject3D) : void
      {
         if(hasMouseMoved())
         {
            dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_OVER,DO3D);
         }
      }
      
      protected function resolveRenderHitData() : void
      {
         renderHitData = viewport.hitTestPoint2D(currentMousePos) as RenderHitData;
      }
      
      public function updateRenderHitData() : void
      {
         resolveRenderHitData();
         currentDisplayObject3D = renderHitData.displayObject3D;
         currentMaterial = renderHitData.material;
         manageOverOut();
      }
      
      protected function hasMouseMoved() : Boolean
      {
         currentMousePos.x = container.mouseX;
         currentMousePos.y = container.mouseY;
         return !currentMousePos.equals(lastMousePos);
      }
      
      protected function dispatchObjectEvent(event:String, DO3D:DisplayObject3D) : void
      {
         var x:Number = NaN;
         var y:Number = NaN;
         var ev:InteractiveScene3DEvent = null;
         if(Boolean(renderHitData) && renderHitData.hasHit)
         {
            x = renderHitData.u ? renderHitData.u : 0;
            y = renderHitData.v ? renderHitData.v : 0;
            ev = new InteractiveScene3DEvent(event,DO3D,container,renderHitData.renderable as Triangle3D,x,y,renderHitData);
            ev.renderHitData = renderHitData;
            dispatchEvent(ev);
            DO3D.dispatchEvent(ev);
         }
         else
         {
            dispatchEvent(new InteractiveScene3DEvent(event,DO3D,container));
            if(DO3D)
            {
               DO3D.dispatchEvent(new InteractiveScene3DEvent(event,DO3D,container));
            }
         }
      }
      
      protected function handleMouseDoubleClick(e:MouseEvent) : void
      {
         if(e is IVirtualMouseEvent)
         {
            return;
         }
         if(Boolean(renderHitData) && renderHitData.hasHit)
         {
            dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_DOUBLE_CLICK,currentDisplayObject3D);
         }
      }
      
      protected function handleMouseRelease(e:MouseEvent) : void
      {
         if(e is IVirtualMouseEvent)
         {
            return;
         }
         MOUSE_IS_DOWN = false;
         if(virtualMouse)
         {
            virtualMouse.release();
         }
         if(Boolean(Mouse3D.enabled) && Boolean(renderHitData) && renderHitData.renderable != null)
         {
            mouse3D.updatePosition(renderHitData);
         }
         if(Boolean(renderHitData) && renderHitData.hasHit)
         {
            dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_RELEASE,currentDisplayObject3D);
         }
      }
      
      protected function handleAddedToStage(e:Event) : void
      {
         container.removeEventListener(Event.ADDED_TO_STAGE,handleAddedToStage);
         initVirtualMouse();
         initListeners();
      }
      
      protected function handleMouseOut(DO3D:DisplayObject3D) : void
      {
         var mat:MovieMaterial = null;
         if(!hasMouseMoved())
         {
            return;
         }
         if(DO3D)
         {
            mat = DO3D.material as MovieMaterial;
            if(mat)
            {
               virtualMouse.exitContainer();
            }
         }
         dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_OUT,DO3D);
      }
      
      protected function manageOverOut() : void
      {
         if(!enableOverOut)
         {
            return;
         }
         if(Boolean(renderHitData) && renderHitData.hasHit)
         {
            if(!currentMouseDO3D && Boolean(currentDisplayObject3D))
            {
               handleMouseOver(currentDisplayObject3D);
               currentMouseDO3D = currentDisplayObject3D;
            }
            else if(Boolean(currentMouseDO3D) && currentMouseDO3D != currentDisplayObject3D)
            {
               handleMouseOut(currentMouseDO3D);
               handleMouseOver(currentDisplayObject3D);
               currentMouseDO3D = currentDisplayObject3D;
            }
         }
         else if(currentMouseDO3D != null)
         {
            handleMouseOut(currentMouseDO3D);
            currentMouseDO3D = null;
         }
      }
      
      public function destroy() : void
      {
         viewport = null;
         renderHitData = null;
         currentDisplayObject3D = null;
         currentMaterial = null;
         currentMouseDO3D = null;
         virtualMouse.stage = null;
         virtualMouse.container = null;
         container.removeEventListener(MouseEvent.MOUSE_DOWN,handleMousePress);
         container.removeEventListener(MouseEvent.MOUSE_UP,handleMouseRelease);
         container.removeEventListener(MouseEvent.CLICK,handleMouseClick);
         container.removeEventListener(MouseEvent.DOUBLE_CLICK,handleMouseDoubleClick);
         if(container.stage)
         {
            container.stage.removeEventListener(Event.ENTER_FRAME,handleEnterFrame);
         }
         container = null;
      }
      
      public function init() : void
      {
         if(container)
         {
            if(container.stage)
            {
               initVirtualMouse();
               initListeners();
            }
            else
            {
               container.addEventListener(Event.ADDED_TO_STAGE,handleAddedToStage,false,0,true);
            }
         }
      }
      
      protected function handleMousePress(e:MouseEvent) : void
      {
         if(e is IVirtualMouseEvent)
         {
            return;
         }
         MOUSE_IS_DOWN = true;
         if(virtualMouse)
         {
            virtualMouse.press();
         }
         if(Boolean(Mouse3D.enabled) && Boolean(renderHitData) && renderHitData.renderable != null)
         {
            mouse3D.updatePosition(renderHitData);
         }
         if(Boolean(renderHitData) && renderHitData.hasHit)
         {
            dispatchObjectEvent(InteractiveScene3DEvent.OBJECT_PRESS,currentDisplayObject3D);
         }
      }
   }
}

