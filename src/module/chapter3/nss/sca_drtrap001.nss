// Swinging blades from above. Inspired by "q6_blades_trap" from HOTU Ch.2

#include "X0_I0_SPELLS"

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 effect eBlades=EffectVisualEffect(VFX_FNF_SWINGING_BLADE);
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

 effect eDamageA=EffectDamage(nDamageA,DAMAGE_TYPE_SLASHING);
 effect eDamageB=EffectDamage(nDamageB,DAMAGE_TYPE_SLASHING);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlades,GetLocation(oPC));

 if (!MySavingThrow(SAVING_THROW_REFLEX,oPC,nDCa,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oPC,4.0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oPC);
   AssignCommand(oPC,SpeakString("Massive Blades sweep down from the ceiling, striking you!"));
  }

 else
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oPC,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
   AssignCommand(oPC,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but you succeed in dodging them."));
  }

 if (nZar==ASSOCIATE_TYPE_HENCHMAN && !MySavingThrow(SAVING_THROW_REFLEX,oZar,nDCb,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlades,GetLocation(oZar));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oZar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oZar,4.0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oZar);
   AssignCommand(oZar,SpeakString("Massive Blades sweep down from the ceiling, striking Zarala!"));
  }

 else if (nZar==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlades,GetLocation(oZar));
   AssignCommand(oZar,ClearAllActions());
   AssignCommand(oZar,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
   AssignCommand(oZar,SpeakString("Massive Blades sweep down from the ceiling, striking at Zarala, but she dodges successfully."));
  }

 SetLocked(OBJECT_SELF,FALSE);
 ActionOpenDoor(OBJECT_SELF);
}
