#include "x0_i0_match"
#include "nw_i0_spells"
#include "prc_inc_spells"
void main()
{
 object oPC=GetEnteringObject();
 effect eZap=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 int nDamageA=d6(42);
 int nDC=40;
 object oArea=GetArea(OBJECT_SELF);
 int nCount=GetLocalInt(oArea,"GRIDCOUNT");

 if (GetLocalInt(oArea,"GRIDACTIVE")==FALSE)
  return;

 if (GetObjectType(oPC) != OBJECT_TYPE_CREATURE)
  return;

 if (!spellsIsTarget(oPC,SPELL_TARGET_STANDARDHOSTILE,OBJECT_SELF))
  return;

 if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC))
   {
    nDamageA=nDamageA/2;
    nDC=28;
   }

  else if (GetHasFeat(FEAT_EVASION,oPC))
   {
    nDC=28;
   }

 effect eDamageA=EffectDamage(nDamageA,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(nDamageA/4,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageC=EffectDamage(d4(2));

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);

 if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oPC,nDC,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
   AssignCommand(oPC,SpeakString("A bolt of lightning shoots down, striking you!"));
  }

 else
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oPC,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oPC);
   AssignCommand(oPC,SpeakString("A bolt of lightning shoots down, striking at you, though you dodge and avoid taking the worst of it."));
  }

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oPC);
 SetLocalInt(oArea,"GRIDCOUNT",nCount+1);
}
