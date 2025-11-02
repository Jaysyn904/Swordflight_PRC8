void main()
{
 object oPortA=GetObjectByTag("wp_portabl002");
 object oPortB=GetObjectByTag("wp_portabl001");
 location lPortA=GetLocation(oPortA);
 location lPortB=GetLocation(oPortB);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==TRUE)
  {
   SpeakString("Further uses of the lever do not appear to do anything.");
  }

 else
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portabl001",lPortA,TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portabl002",lPortB,TRUE);
   SpeakString("Manipulation of the lever causes a portal to form before you.");
   SetMapPinEnabled(oPortA,1);
   SetMapPinEnabled(oPortB,1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
