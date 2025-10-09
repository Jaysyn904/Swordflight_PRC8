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
 int nDone=GetLocalInt(OBJECT_SELF,"BLASTDONE");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlast,oPC);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"XP Reward (first time only):");
   GiveXPToCreature(oPC,50);
   SetLocalInt(OBJECT_SELF,"BLASTDONE",TRUE);
  }
}
