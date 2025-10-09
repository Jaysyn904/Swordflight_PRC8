void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nState=GetLocalInt(OBJECT_SELF,"ACTIVE");
 location lPortA=GetLocation(GetObjectByTag("wp_dragons004"));
 location lPortB=GetLocation(GetObjectByTag("wp_dragons005"));
 object oPortA=GetObjectByTag("pl_portal004");
 object oPortB=GetObjectByTag("pl_portal005");
 object oMapA=GetObjectByTag("wp_dragons004");
 object oMapB=GetObjectByTag("wp_dragons005");

 if (nState==FALSE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal004",lPortA,TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal005",lPortB,TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocalInt(OBJECT_SELF,"ACTIVE",TRUE);
   SendMessageToPC(oPC,"Using the lever on this pillar causes a portal to appear nearby");
   SetMapPinEnabled(oMapA,1);
   SetMapPinEnabled(oMapB,1);

   if (nDone==FALSE)
    {
     GiveXPToCreature(oPC,50);
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
    }
  }

 else
  {
   DestroyObject(oPortA,0.3);
   DestroyObject(oPortB,0.3);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"ACTIVE",FALSE);
   SendMessageToPC(oPC,"Using the lever again causes the portal to disappear.");
   SetMapPinEnabled(oMapA,0);
   SetMapPinEnabled(oMapB,0);
  }
}
