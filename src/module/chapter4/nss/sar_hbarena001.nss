#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 object oReference=GetObjectByTag("wp_dr_monarena001");
 int nHere=GetLocalInt(OBJECT_SELF,"PCHERE");
 object oTarget=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC,oReference);
 effect eZapA=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eZapB=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_FIRE);
 int nDamage=d6(36);
 int nDC=36;
 int nRnd=Random(2)+1;

 if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
   {
    nDC=24;
   }

 effect eDamageA=EffectDamage(nDamage,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(nDamage,DAMAGE_TYPE_FIRE);
 effect eDamageC=EffectDamage(nDamage/2,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageD=EffectDamage(nDamage/2,DAMAGE_TYPE_FIRE);

 if (nHere==FALSE)
  return;

 if (nRnd==1)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapA,oTarget);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC,SAVING_THROW_TYPE_ELECTRICITY))
    {
     if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget))
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);

     else
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oTarget);

     SendMessageToPC(oTarget,"A bolt of lightning shoots down, striking you!");
    }

   else if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
    {
     SendMessageToPC(oTarget,"A bolt of lightning shoots down, striking at you, but you dodge and avoid taking damage.");
    }

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);
     SendMessageToPC(oTarget,"A bolt of lightning shoots down, striking at you, though you dodge and avoid taking the worst of it.");
    }
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapB,oTarget);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC,SAVING_THROW_TYPE_FIRE))
    {
     if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget))
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);

     else
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oTarget);

     SendMessageToPC(oTarget,"A spear of flame shoots down, striking you!");
    }

   else if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
    {
     SendMessageToPC(oTarget,"A spear of flame shoots down, striking at you, but you dodge and avoid taking damage.");
    }

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);
     SendMessageToPC(oTarget,"A spear of flame shoots down, striking at you, though you dodge and avoid taking the worst of it.");
    }
  }
}
