//Hits nearby objects with lightning bolts
//loosely based on "hx_denfire_hb" from the HOTU campaign

#include "x0_i0_match"
#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 //Make it simple to activate or de-activate through scripting elsewhere
 if (GetLocalInt(OBJECT_SELF,"DEACTIVATE")==TRUE)
  return;

 // Only active if PC is in area.
 if(GetArea(GetFirstPC()) != GetArea(OBJECT_SELF))
  return;

 //float fSize=GetLocalFloat(OBJECT_SELF,"MYSPHERE");
 float fSize=15.0;
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE, fSize, GetLocation(OBJECT_SELF));
 effect eZapA=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eZapB=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_FIRE);
 int nDamage=d6(36);
 int nDC=36;
 int nRnd=Random(2)+1;
 effect eDamageA=EffectDamage(nDamage,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(nDamage,DAMAGE_TYPE_FIRE);
 effect eDamageC=EffectDamage(nDamage/2,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageD=EffectDamage(nDamage/2,DAMAGE_TYPE_FIRE);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_acidfog006","ss_acidfog007","****");
 effect eBoom=EffectVisualEffect(VFX_IMP_ACID_L);

 while(GetIsObjectValid(oTarget))
  {
   if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget))
    {
     if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
      nDC=nDC-(d6()+2);

    //ApplyEffectToObject(DURATION_TYPE_INSTANT,eBoom,oTarget);
    //ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,GetLocation(oTarget),90.0);
     ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
     ActionCastSpellAtObject(SPELL_ISAACS_GREATER_MISSILE_STORM,oTarget,METAMAGIC_ANY,TRUE);
     ActionCastSpellAtObject(SPELL_CONFUSION,oTarget,METAMAGIC_ANY,TRUE);
     ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);

     if (nRnd==1)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapA,oTarget);

       if (GetHasEffect(EFFECT_TYPE_PARALYZE,oTarget) || GetHasEffect(EFFECT_TYPE_STUNNED,oTarget))
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oTarget);

       else if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC,SAVING_THROW_TYPE_ELECTRICITY))
        {
          if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget))
           ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);

          else
           ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oTarget);

          if (GetIsPC(oTarget))
           SendMessageToPC(oTarget,"A bolt of lightning shoots down, striking you!");
        }

       else if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
        {
         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A bolt of lightning shoots down, striking at you, but you dodge and avoid taking damage.");
        }

       else
        {
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);

         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A bolt of lightning shoots down, striking at you, though you dodge and avoid taking the worst of it.");
        }
      }

     else
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapB,oTarget);

       if (GetHasEffect(EFFECT_TYPE_PARALYZE,oTarget) || GetHasEffect(EFFECT_TYPE_STUNNED,oTarget))
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oTarget);

       else if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC,SAVING_THROW_TYPE_FIRE))
        {
         if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget))
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);

         else
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oTarget);

         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A spear of flame shoots down, striking you!");
        }

       else if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
        {
         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A spear of flame shoots down, striking at you, but you dodge and avoid taking damage.");
        }

       else
        {
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);

         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A spear of flame shoots down, striking at you, though you dodge and avoid taking the worst of it.");
        }
      }
    }

   oTarget=GetNextObjectInShape(SHAPE_SPHERE, fSize, GetLocation(OBJECT_SELF));
  }
}
