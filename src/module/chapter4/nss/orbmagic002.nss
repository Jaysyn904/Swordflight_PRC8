#include "x2_inc_switches"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oOrb;
 effect eVisA=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eVisB=EffectVisualEffect(VFX_FNF_LOS_NORMAL_20);
 effect eHit=EffectDamage(60+d6(18));
 effect ePoison=EffectPoison(POISON_PURPLE_WORM_POISON);
 effect eSick=EffectDisease(DISEASE_SOLDIER_SHAKES);


 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oOrb=GetItemActivated();
   int nLevel=GetHitDice(oPC);
   int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
   int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
   int nXP=480+(nSpcft*3)+(nUmd*2)+d100();


   GiveXPToCreature(oPC,nXP);
   FloatingTextStringOnCreature("Alleged to be able to infuse you with knowledge and power, the orb at first appears to do this, but then something goes wrong and the energies it releases begin to harm you.",oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,GetLocation(oPC));'
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eSick,oPC);
   AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_PAIN1));
  }
}
