void main()
{
 object oPC=GetLastUsedBy();
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_acidfog006","ss_acidfog007","****");
 effect eBoom=EffectVisualEffect(VFX_IMP_ACID_L);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eBoom,oPC);
   ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,GetLocation(oDoor),120.0);
   SpeakString("The lever unlocks and opens the door before you, but also causes a cloud of noxious gas to spew out around it.");
  }

 else
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   SpeakString("The lever closes and locks the door before you.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
