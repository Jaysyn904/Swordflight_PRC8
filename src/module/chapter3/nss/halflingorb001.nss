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
   //int nBonus=(8000/nLevel)+d100();
   int nReward=(nLevel*1000); //+nBonus;

   GiveXPToCreature(oPC,nReward);
   FloatingTextStringOnCreature("The orb vanishes as its energies are transferred to you, infusing you with knowledge and power, the equivalent of much adventuring experience.",oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,GetLocation(oPC));
  }
}
