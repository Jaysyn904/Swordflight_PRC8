#include "nw_i0_plot"

void main()
{
 object oPC=GetPCSpeaker();
 int nDamage=GetCurrentHitPoints(oPC)-d6();
 int nAlign=GetGoodEvilValue(oPC);

 if (nDamage < 1)
  nDamage=1;

 effect eBlastA=EffectDamage(nDamage,DAMAGE_TYPE_DIVINE);
 effect eBlastB=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_HOLY);
 effect eBlast=EffectLinkEffects(eBlastB,eBlastA);
 //int nDone=GetLocalInt(OBJECT_SELF,"BLASTDONE");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlast,oPC);
 AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
 GiveXPToCreature(oPC,75);

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
