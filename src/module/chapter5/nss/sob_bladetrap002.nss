// Swinging blades from above...  "q6_blades_trap" from HOTU Ch.2, modified

#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 object oPC=GetEnteringObject();
 effect eBlades=EffectVisualEffect(VFX_FNF_SWINGING_BLADE);
 effect eBlood=EffectVisualEffect(VFX_COM_CHUNK_RED_MEDIUM);
 effect eKnock=EffectKnockdown();
 int nDamage=d6(24);
 int nDC=36;
 object oMaster=GetMaster(oPC);
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 1);
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 2);
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 3);

 if (GetHasFeat(FEAT_IMPROVED_EVASION,oPC))
   {
    nDamage=nDamage/2;
    nDC=20;
   }

  else if (GetHasFeat(FEAT_EVASION,oPC))
   {
    nDC=24;
   }

 effect eDamage=EffectDamage(nDamage,DAMAGE_TYPE_SLASHING);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlades,GetLocation(oPC));

 if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oPC,nDC,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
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

 if (GetIsObjectValid(oMaster) && GetDistanceBetween(oPC,oMaster) < 5.0)
  {
   string sNameA=GetName(oMaster);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oMaster,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oMaster);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oMaster,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oMaster);
     AssignCommand(oMaster,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameA+"!"));
    }

   else
    {
     AssignCommand(oMaster,ClearAllActions());
     AssignCommand(oMaster,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oMaster,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameA+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oAnimal) && GetDistanceBetween(oPC,oAnimal) < 5.0)
  {
   string sNameB=GetName(oAnimal);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oAnimal,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oAnimal);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oAnimal,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oAnimal);
     AssignCommand(oAnimal,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameB+"!"));
    }

   else
    {
     AssignCommand(oAnimal,ClearAllActions());
     AssignCommand(oAnimal,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oAnimal,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameB+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oFamiliar) && GetDistanceBetween(oPC,oFamiliar) < 5.0)
  {
   string sNameC=GetName(oFamiliar);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oFamiliar,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oFamiliar);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oFamiliar,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oFamiliar);
     AssignCommand(oFamiliar,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameC+"!"));
    }

   else
    {
     AssignCommand(oFamiliar,ClearAllActions());
     AssignCommand(oFamiliar,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oFamiliar,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameC+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oSummoned) && GetDistanceBetween(oPC,oSummoned) < 5.0)
  {
   string sNameD=GetName(oSummoned);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oSummoned,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oSummoned);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oSummoned,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oSummoned);
     AssignCommand(oSummoned,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameD+"!"));
    }

   else
    {
     AssignCommand(oSummoned,ClearAllActions());
     AssignCommand(oSummoned,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oSummoned,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameD+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oDominated) && GetDistanceBetween(oPC,oDominated) < 5.0)
  {
   string sNameE=GetName(oDominated);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oDominated,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oDominated);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oDominated,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oDominated);
     AssignCommand(oDominated,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameE+"!"));
    }

   else
    {
     AssignCommand(oDominated,ClearAllActions());
     AssignCommand(oDominated,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oDominated,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameE+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oHenchman1) && GetDistanceBetween(oPC,oHenchman1) < 5.0)
  {
   string sNameF=GetName(oHenchman1);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oHenchman1,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman1);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oHenchman1,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oHenchman1);
     AssignCommand(oHenchman1,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameF+"!"));
    }

   else
    {
     AssignCommand(oHenchman1,ClearAllActions());
     AssignCommand(oHenchman1,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oHenchman1,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameF+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oHenchman2) && GetDistanceBetween(oPC,oHenchman2) < 5.0)
  {
   string sNameG=GetName(oHenchman2);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oHenchman2,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman2);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oHenchman2,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oHenchman2);
     AssignCommand(oHenchman2,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameG+"!"));
    }

   else
    {
     AssignCommand(oHenchman2,ClearAllActions());
     AssignCommand(oHenchman2,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oHenchman2,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameG+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oHenchman3) && GetDistanceBetween(oPC,oHenchman3) < 5.0)
  {
   string sNameH=GetName(oHenchman3);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oHenchman3,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman3);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oHenchman3,4.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oHenchman3);
     AssignCommand(oHenchman3,SpeakString("Massive Blades sweep down from the ceiling, striking "+sNameH+"!"));
    }

   else
    {
     AssignCommand(oHenchman3,ClearAllActions());
     AssignCommand(oHenchman3,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oHenchman3,SpeakString("Massive Blades sweep down from the ceiling, striking at you, but "+sNameH+" succeeds in dodging them."));
    }
  }

 //DestroyObject(OBJECT_SELF,6.0);
}
