//Zapped by lightning

#include "X0_I0_SPELLS"

void main()
{
 object oPC=GetLastUsedBy();
 effect eZap=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 int nDamageA=d6(22);
 int nDC=36;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC))
   {
    nDamageA=nDamageA/2;
    nDC=20;
   }

  else if (GetHasFeat(FEAT_EVASION,oPC))
   {
    nDC=20;
   }

 effect eDamageA=EffectDamage(nDamageA,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(nDamageA/4,DAMAGE_TYPE_ELECTRICAL);

 PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
 DelayCommand(1.0,PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);

 if (!MySavingThrow(SAVING_THROW_REFLEX,oPC,nDC,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
   AssignCommand(oPC,SpeakString("Pulling the lever causes a bolt of lightning to shoot down, striking you!"));
  }

 else
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oPC,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oPC);
   AssignCommand(oPC,SpeakString("Pulling the lever causes a bolt of lightning to shoot down, striking at you, though you dodge and avoid taking the worst of it."));
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
