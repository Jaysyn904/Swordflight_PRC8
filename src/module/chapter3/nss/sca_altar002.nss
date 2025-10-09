//Gives PC rewards, and adjusts alignment, for worshipping evil powers.

#include "nw_i0_plot"

void main()
{
 object oPC = GetPCSpeaker();
 effect eStr=EffectAbilityIncrease(ABILITY_STRENGTH,2);
 effect eCon=EffectAbilityIncrease(ABILITY_CONSTITUTION,2);
 effect eWis=EffectAbilityIncrease(ABILITY_WISDOM,2);
 effect eHeal=EffectHeal(GetMaxHitPoints(oPC));
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_X);
 int nAlign=GetGoodEvilValue(oPC);
 int nXP=50;

 if (nAlign==0)
  {
   nXP=65;
  }

 //ActionPauseConversation();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,3);
 RemoveEffects(oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eStr,oPC,2160.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCon,oPC,2160.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eWis,oPC,2160.0);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 //ActionResumeConversation();
}
