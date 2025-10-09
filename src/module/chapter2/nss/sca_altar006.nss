#include "nw_i0_plot"

void main()
{
 object oPC=GetPCSpeaker();
 int nDamage=GetCurrentHitPoints(oPC)-d6();

 if (nDamage < 1)
  nDamage=1;

 effect eBlastA=EffectDamage(nDamage,DAMAGE_TYPE_DIVINE);
 effect eBlastB=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_HOLY);
 effect eBlast=EffectLinkEffects(eBlastB,eBlastA);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlast,oPC);

 if (GetGoodEvilValue(oPC) <= 50)
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
  }

 else if (GetGoodEvilValue(oPC) > 50)
  {
   AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
  }

 if (GetLawChaosValue(oPC) <= 50)
  {
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);
  }

 else if (GetLawChaosValue(oPC) > 50)
  {
   AdjustAlignment(oPC,ALIGNMENT_LAWFUL,2);
  }

 SendMessageToPC(oPC,"XP Reward (first time only):");
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
