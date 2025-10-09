#include "x2_inc_switches"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oOrb;
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_FNF_LOS_NORMAL_20);


 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oOrb=GetItemActivated();
   int nLevel=GetHitDice(oPC);
   int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
   int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
   int nBase=72000/nLevel; //80000
   int nXP=nBase+(nSpcft*3)+(nUmd*2)+d100(2);

   GiveXPToCreature(oPC,nXP);
   FloatingTextStringOnCreature("The orb vanishes as its energies are transferred to you, infusing you with knowledge and power, the equivalent of much adventuring experience.",oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,GetLocation(oPC));
  }
}
