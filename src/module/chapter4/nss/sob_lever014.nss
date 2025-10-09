#include "x0_i0_match"
#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 object oPC=GetLastUsedBy();
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);
 int nDist=GetLocalInt(OBJECT_SELF,"DISTANT");
 float fDist=GetDistanceBetween(OBJECT_SELF,oDoor);
 effect eZapA=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eZapB=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_FIRE);
 int nDamage=d6(36);
 int nDC=36;
 int nRnd=Random(2)+1;
 effect eDamageA=EffectDamage(nDamage,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(nDamage,DAMAGE_TYPE_FIRE);
 effect eDamageC=EffectDamage(nDamage/2,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageD=EffectDamage(nDamage/2,DAMAGE_TYPE_FIRE);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nReward=60+d10(2);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));

   if (fDist > 15.0)
    SpeakString("As you operate the lever, you hear in the distance the sound of a door opening somewhere.");

   else
    SpeakString("The lever unlocks and opens the door before you.");
  }

 else
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);

   if (fDist > 15.0)
    SpeakString("As you operate the lever, you hear in the distance the sound of a door closing somewhere.");

   else
    SpeakString("The lever closes and locks the door before you.");
  }

 if (nRnd==1)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapA,oPC);

       if (GetHasEffect(EFFECT_TYPE_PARALYZE,oPC) || GetHasEffect(EFFECT_TYPE_STUNNED,oPC))
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);

       else if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oPC,nDC,SAVING_THROW_TYPE_ELECTRICITY))
        {
          if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC))
           ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oPC);

          else
           ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);

          if (GetIsPC(oPC))
           SendMessageToPC(oPC,"Operating the lever causes a bolt of lightning to shoot down, striking you!");
        }

       else if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC) || GetHasFeat(FEAT_EVASION,oPC))
        {
         if (GetIsPC(oPC))
          {
           SendMessageToPC(oPC,"Operating the lever causes a bolt of lightning to shoot down, striking at you, but you dodge and avoid taking damage.");

           if (nDone==FALSE)
            {
             GiveXPToCreature(oPC,nReward);
             SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
            }
          }
        }

       else
        {
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oPC);

         if (GetIsPC(oPC))
          {
           SendMessageToPC(oPC,"Operating the lever causes a bolt of lightning to shoot down, striking at you, though you dodge and avoid taking the worst of it.");

           if (nDone==FALSE)
            {
             GiveXPToCreature(oPC,nReward/2);
             SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
            }
          }
        }
      }

 else
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapB,oPC);

       if (GetHasEffect(EFFECT_TYPE_PARALYZE,oPC) || GetHasEffect(EFFECT_TYPE_STUNNED,oPC))
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oPC);

       else if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oPC,nDC,SAVING_THROW_TYPE_FIRE))
        {
         if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC))
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oPC);

         else
          ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oPC);

         if (GetIsPC(oPC))
          SendMessageToPC(oPC,"Operating the lever causes a spear of flame to shoot down, striking you!");
        }

       else if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC) || GetHasFeat(FEAT_EVASION,oPC))
        {
         if (GetIsPC(oPC))
          SendMessageToPC(oPC,"Operating the lever causes a spear of flame to shoot down, striking at you, but you dodge and avoid taking damage.");

          if (nDone==FALSE)
            {
             GiveXPToCreature(oPC,nReward);
             SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
            }
        }

       else
        {
         ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oPC);

         if (GetIsPC(oPC))
          SendMessageToPC(oPC,"Operating the lever causes a spear of flame to shoot down, striking at you, though you dodge and avoid taking the worst of it.");

         if (nDone==FALSE)
            {
             GiveXPToCreature(oPC,nReward/2);
             SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
            }
        }
      }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
