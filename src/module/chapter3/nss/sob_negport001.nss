#include "s_library001"

void main()
{
 object oPC=GetLastUsedBy();
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 object oPort;
 object oNierva=GetObjectByTag("nierva001");
 object oZar=GetObjectByTag("zarala001");
 object oRog=GetItemPossessedBy(oNierva,"roguestone001");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 if (!GetIsPC(oPC))
  return;

 if (nID==1)
  oPort=GetNearestObjectByTag("wp_negport002");

 else
  oPort=GetNearestObjectByTag("wp_negport001");

 location lPort=GetLocation(oPort);

 if (GetAssociateType(oNierva) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Nierva with you when interacting with this object.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when interacting with this object.");

 else if (!GetIsObjectValid(oRog))
  AssignCommand(oNierva,SpeakString("If I had a Rogue Stone I could transport to the other side from here."));

 else
  {
   FullJump(oPC,lPort);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(OBJECT_SELF));
   FloatingTextStringOnCreature("You teleport across the dark barrier.",oPC);
   DelayCommand(1.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lPort));
   DelayCommand(1.0,AssignCommand(oNierva,SpeakString("As you see, I have used the Rogue Stone to transport us through the barrier.")));
  }

}
