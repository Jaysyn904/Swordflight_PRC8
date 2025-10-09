#include "s_library001"

void main()
{
 object oPC=GetLastOpenedBy();
 location lPC=GetLocation(oPC);
 location lPort=GetLocation(GetObjectByTag(GetLocalString(OBJECT_SELF,"MYJUMP")));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 effect eLightning=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eStrike=EffectDamage(d6(3),DAMAGE_TYPE_ELECTRICAL);
 effect eZap=EffectLinkEffects(eLightning,eStrike);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lPC);
 DelayCommand(1.0,FullJump(oPC,lPort));
 DelayCommand(1.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lPort));
 DelayCommand(2.5,AssignCommand(oPC,SpeakString("Opening the chest teleports you to another section of the maze.")));

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
