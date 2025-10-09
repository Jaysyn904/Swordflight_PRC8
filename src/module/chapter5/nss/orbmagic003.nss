/*1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");
 int nPenalty=GetLocalInt(GetModule(),"BASERSPWNPEN");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
 SetLocalInt(GetModule(),"BASERSPWNLIMIT",nLimit+2);
 SetLocalInt(GetModule(),"BASERSPWNPEN",nPenalty-2);
 SendMessageToPC(oPC,"You use the crystal's power.");
 GiveXPToCreature(oPC,150+nSpCraft+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}*/
#include "x2_inc_switches"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oOrb;
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_FNF_LOS_NORMAL_20);
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");
 int nPenalty=GetLocalInt(GetModule(),"BASERSPWNPEN");


 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oOrb=GetItemActivated();
   int nLevel=GetHitDice(oPC);
   int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
   int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
   int nBase=2000/nLevel;
   int nXP=nBase+(nSpcft*3)+(nUmd*2)+d10(2);
   SetLocalInt(GetModule(),"BASERSPWNLIMIT",nLimit+1);
   SetLocalInt(GetModule(),"BASERSPWNPEN",nPenalty-1);

   GiveXPToCreature(oPC,nXP);
   FloatingTextStringOnCreature("The orb vanishes as its energies are transferred to you, having the effect of enhancing your connection to your home plane. [Note: Using this device has increased your available respawns by 1, and reduced the XP loss for respawing by 1/level!]",oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,GetLocation(oPC));
  }
}
