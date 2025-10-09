#include "x0_i0_match"
#include "nw_i0_spells"
#include "prc_inc_spells"
#include "prc_inc_racial"

void main()
{
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);
 int nRace;
 int nRndA=d6(2)+3;
 int nRndB=d4()+2;
 int nDC=24+d6(3);

 while(GetIsObjectValid(oTarget))
  {
   nRace=MyPRCGetRacialType(oTarget);

   if (nRace != RACIAL_TYPE_UNDEAD && nRace != RACIAL_TYPE_CONSTRUCT)
    {
     if (GetHasEffect(EFFECT_TYPE_PARALYZE,oTarget) || GetHasEffect(EFFECT_TYPE_STUNNED,oTarget) || GetHasEffect(EFFECT_TYPE_ENTANGLE))
      {
       nRndA=nRndA*3;
       nRndB=nRndB*3;
      }

     else if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC))
      {
       nRndA=nRndA*2;
       nRndB=nRndB*2;
      }

     effect eDamA=EffectDamage(nRndA,DAMAGE_TYPE_NEGATIVE);
     effect eDamB=EffectDamage(nRndB,DAMAGE_TYPE_MAGICAL);
     effect eHit=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
     effect eDrn=SupernaturalEffect(EffectNegativeLevel(1));
     effect eVine=EffectVisualEffect(VFX_DUR_ENTANGLE);
     effect eHold=EffectEntangle();
     effect eTangle=EffectLinkEffects(eHold,eVine);

     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamB,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);

     if (d3()==2 && !PRCMySavingThrow(SAVING_THROW_FORT,oTarget,nDC-8))
      ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDrn,oTarget);

     if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC-8))
      ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eTangle,oTarget,18.0);

     if (GetIsPC(oTarget))
      SendMessageToPC(oTarget,"Writhing Tendrils imbued with Negative Energy strike at you.");
    }

    oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
