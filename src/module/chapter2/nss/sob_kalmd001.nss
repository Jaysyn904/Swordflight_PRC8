void main()
{
 int nReady=GetLocalInt(GetArea(OBJECT_SELF),"READY");
 int nSet=GetLocalInt(OBJECT_SELF,"SET");
 object oLightA=GetNearestObjectByTag("x3_plc_slightr");
 object oLightB=GetNearestObjectByTag("x3_plc_slightg");
 location lSelf=GetLocation(OBJECT_SELF);

 if (nReady==TRUE && nSet==FALSE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   DestroyObject(oLightA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"x3_plc_slightg",lSelf);
   SetLocalInt(OBJECT_SELF,"SET",TRUE);
   SpeakString("This device is now set.");
  }

  else if (nReady==TRUE && nSet==TRUE)
   {
    ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
    DestroyObject(oLightB);
    CreateObject(OBJECT_TYPE_PLACEABLE,"x3_plc_slightr",lSelf);
    SetLocalInt(OBJECT_SELF,"SET",FALSE);
    SpeakString("This device has been unset.");
   }

  else
   {
    SpeakString("This device appears desinged to be pressed down into the floor, but is currently locked in place.");
   }
}
