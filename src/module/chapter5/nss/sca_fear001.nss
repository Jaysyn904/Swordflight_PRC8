#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 object oPC=GetPCSpeaker();
 effect eFear=EffectFrightened();
 effect eMind=EffectVisualEffect(VFX_DUR_MIND_AFFECTING_FEAR);
 effect eLink=EffectLinkEffects(eFear, eMind);
 effect eVis=EffectVisualEffect(VFX_IMP_SONIC);
 effect eVis2=EffectVisualEffect(VFX_IMP_DEATH);
 int nHit=d6(6)+12;
 effect eHitA=EffectDamage(nHit,DAMAGE_TYPE_SONIC);
 effect eHitB=EffectDamage(nHit);
 effect eHitC=EffectDamage(nHit/3,DAMAGE_TYPE_SONIC);
 effect eHitD=EffectDamage(nHit/3);
 int nLevel=GetHitDice(oPC);
 int nDC=nLevel+10;
 float fDuration=20.0;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eLink,oPC,fDuration);

 if (!PRCMySavingThrow(SAVING_THROW_FORT,oPC,nDC))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitD,oPC);
  }

 SendMessageToPC(oPC,"The magical terror takes a toll on you.");
}
