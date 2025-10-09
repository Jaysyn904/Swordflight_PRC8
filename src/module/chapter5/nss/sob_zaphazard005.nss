//shoots electrical or cold beams at nearby targets

#include "x0_i0_match"
#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 object oArea=GetArea(OBJECT_SELF);

 //Make it simple to activate or de-activate through scripting elsewhere
 if (GetLocalInt(OBJECT_SELF,"DEACTIVATE")==TRUE)
  return;

 /*if (GetLocalInt(oArea,"EVADEOFF")==TRUE)
  return;*/

 // Only active if PC is in area.
 if(GetArea(GetFirstPC()) != oArea)
  return;

 location lSelf=GetLocation(OBJECT_SELF);
 float fSize;
 object oTarget;
 effect eBeamA=EffectBeam(VFX_BEAM_LIGHTNING,OBJECT_SELF,BODY_NODE_CHEST);
 effect eBeamB=EffectBeam(VFX_BEAM_COLD,OBJECT_SELF,BODY_NODE_CHEST);
 int nDamage=d6(18);
 int nDC=40;
 int nRnd=Random(2)+1;
 effect eDamageA=EffectDamage(nDamage,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(nDamage,DAMAGE_TYPE_COLD);
 effect eDamageC=EffectDamage(nDamage/2,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageD=EffectDamage(nDamage/2,DAMAGE_TYPE_COLD);
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVATED");

 if (GetLocalInt(OBJECT_SELF,"CUSTOMSIZE")==TRUE)
  fSize=GetLocalFloat(OBJECT_SELF,"MYSIZE");

 else
  fSize=12.0;

 oTarget=GetFirstObjectInShape(SHAPE_SPHERE,fSize,lSelf);

 while(GetIsObjectValid(oTarget))
  {
   if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget))
    {
     if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
      nDC=nDC-(d6()+2);

     if (nActive==FALSE)
      {
       ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
       SetLocalInt(OBJECT_SELF,"ACTIVATED",TRUE);
      }

     else
      {
       ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
       SetLocalInt(OBJECT_SELF,"ACTIVATED",FALSE);
      }

     if (nRnd==1)
      {
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamA,oTarget,2.0);

       if (GetHasEffect(EFFECT_TYPE_PARALYZE,oTarget) || GetHasEffect(EFFECT_TYPE_STUNNED,oTarget))
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oTarget);

       else if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC,SAVING_THROW_TYPE_ELECTRICITY))
        {
          if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget))
           ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);

          else
           ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oTarget);

          if (GetIsPC(oTarget))
           SendMessageToPC(oTarget,"A bolt of lightning shoots from this orb, striking you!");
        }

       else if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
        {
         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A bolt of lightning shoots from a magical orb, striking at you, but you dodge and avoid taking damage.");
        }

       else
        {
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oTarget);

         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A bolt of lightning shoots from a magical orb, striking at you, though you dodge and avoid taking the worst of it.");
        }
      }

     else
      {
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamB,oTarget,2.0);

       if (GetHasEffect(EFFECT_TYPE_PARALYZE,oTarget) || GetHasEffect(EFFECT_TYPE_STUNNED,oTarget))
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oTarget);

       else if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC,SAVING_THROW_TYPE_FIRE))
        {
         if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget))
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);

         else
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oTarget);

         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A freezing cold ray shoots from a magical orb, striking you!");
        }

       else if (GetHasFeat(FEAT_IMPROVED_EVASION,oTarget) || GetHasFeat(FEAT_EVASION,oTarget))
        {
         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A freezing cold ray shoots from a magical orb, striking at you, but you dodge and avoid taking damage.");
        }

       else
        {
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oTarget);

         if (GetIsPC(oTarget))
          SendMessageToPC(oTarget,"A freezing cold ray shoots from a magical orb, striking at you, though you dodge and avoid taking the worst of it.");
        }
      }
    }

   oTarget=GetNextObjectInShape(SHAPE_SPHERE,fSize,lSelf);
  }
}
