//Zapped by lightning

#include "X0_I0_SPELLS"

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 effect eZap=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eBlood=EffectVisualEffect(VFX_COM_CHUNK_RED_MEDIUM);
 effect eKnock=EffectKnockdown();
 int nDamageA=d6(24);
 int nDamageB=d6(21);
 int nDCa=36;
 int nDCb=32;
 int nZar=GetAssociateType(oZar);

 if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC))
   {
    nDamageA=nDamageA/2;
    nDCa=20;
   }

  else if (GetHasFeat(FEAT_EVASION,oPC))
   {
    nDCa=24;
   }

 effect eDamageA=EffectDamage(nDamageA,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(nDamageB,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageC=EffectDamage(nDamageA/4,DAMAGE_TYPE_ELECTRICAL);
 effect eDamageD=EffectDamage(nDamageB/4,DAMAGE_TYPE_ELECTRICAL);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);

 if (!MySavingThrow(SAVING_THROW_REFLEX,oPC,nDCa,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
   AssignCommand(oPC,SpeakString("A bolt of lightning shoots down, striking you!"));
  }

 else
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oPC,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageC,oPC);
   AssignCommand(oPC,SpeakString("A bolt of lightning shoots down, striking at you, but you dodge and avoid taking the worst of it."));
  }

 if (nZar==ASSOCIATE_TYPE_HENCHMAN && !MySavingThrow(SAVING_THROW_REFLEX,oZar,nDCb,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oZar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oZar);
   AssignCommand(oZar,SpeakString("A bolt of lightning shoots down, striking Zarala!"));
  }

 else if (nZar==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oZar,ClearAllActions());
   AssignCommand(oZar,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oZar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageD,oZar);
   AssignCommand(oZar,SpeakString("A bolt of lightning shoots down, striking at Zarala, but she dodges and avoids taking the worst of it."));
  }

 SetLocked(OBJECT_SELF,FALSE);
 ActionOpenDoor(OBJECT_SELF);
}
