//Rocks drop from above, custom trap

#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 object oPC=GetEnteringObject();
 effect eRock=EffectVisualEffect(VFX_COM_CHUNK_STONE_MEDIUM);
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

 if (GetHasFeat(FEAT_STONECUNNING,oPC))
  {
   nDC=nDC-12;
  }

 effect eDamage=EffectDamage(nDamage,DAMAGE_TYPE_BLUDGEONING);

 PlaySound("as_na_rockfallg1");
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oPC));

 if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oPC,nDC,SAVING_THROW_TYPE_TRAP))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oPC,4.0);
   AssignCommand(oPC,SpeakString("You trigger a trap that drops stones from the ceiling, smashing into you!"));
  }

 else
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oPC,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
   AssignCommand(oPC,SpeakString("You trigger a trap that drops stones from the ceiling, but you succeed in dodging them."));
  }

 if (GetIsObjectValid(oMaster) && GetDistanceBetween(oPC,oMaster) < 5.0)
  {
   string sNameA=GetName(oMaster);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oMaster,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oMaster);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oMaster,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oMaster));
     AssignCommand(oMaster,SpeakString("Stones drop from the ceiling, smashing into "+sNameA+"!"));
    }

   else
    {
     AssignCommand(oMaster,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oMaster));
     AssignCommand(oMaster,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oMaster,SpeakString("Stones drop from the ceiling, but "+sNameA+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oAnimal) && GetDistanceBetween(oPC,oAnimal) < 5.0)
  {
   string sNameB=GetName(oAnimal);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oAnimal,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oAnimal);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oAnimal,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oAnimal));
     AssignCommand(oAnimal,SpeakString("Stones drop from the ceiling, smashing into "+sNameB+"!"));
    }

   else
    {
     AssignCommand(oAnimal,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oAnimal));
     AssignCommand(oAnimal,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oAnimal,SpeakString("Stones drop from the ceiling, but "+sNameB+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oFamiliar) && GetDistanceBetween(oPC,oFamiliar) < 5.0)
  {
   string sNameC=GetName(oFamiliar);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oFamiliar,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oFamiliar);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oFamiliar,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oAnimal));
     AssignCommand(oFamiliar,SpeakString("Stones drop from the ceiling, smashing into "+sNameC+"!"));
    }

   else
    {
     AssignCommand(oFamiliar,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oAnimal));
     AssignCommand(oFamiliar,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oFamiliar,SpeakString("Stones drop from the ceiling, but "+sNameC+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oSummoned) && GetDistanceBetween(oPC,oSummoned) < 5.0)
  {
   string sNameD=GetName(oSummoned);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oSummoned,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oSummoned);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oSummoned,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oSummoned));
     AssignCommand(oSummoned,SpeakString("Stones drop from the ceiling, smashing into "+sNameD+"!"));
    }

   else
    {
     AssignCommand(oSummoned,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oSummoned));
     AssignCommand(oSummoned,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oSummoned,SpeakString("Stones drop from the ceiling, but "+sNameD+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oDominated) && GetDistanceBetween(oPC,oDominated) < 5.0)
  {
   string sNameE=GetName(oDominated);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oDominated,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oDominated);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oDominated,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oDominated));
     AssignCommand(oDominated,SpeakString("Stones drop from the ceiling, smashing into "+sNameE+"!"));
    }

   else
    {
     AssignCommand(oDominated,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oDominated));
     AssignCommand(oDominated,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oDominated,SpeakString("Stones drop from the ceiling, but "+sNameE+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oHenchman1) && GetDistanceBetween(oPC,oHenchman1) < 5.0)
  {
   string sNameF=GetName(oHenchman1);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oHenchman1,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman1);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oHenchman1,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oHenchman1));
     AssignCommand(oHenchman1,SpeakString("Stones drop from the ceiling, smashing into "+sNameF+"!"));
    }

   else
    {
     AssignCommand(oHenchman1,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oHenchman1));
     AssignCommand(oHenchman1,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oHenchman1,SpeakString("Stones drop from the ceiling, but "+sNameF+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oHenchman2) && GetDistanceBetween(oPC,oHenchman2) < 5.0)
  {
   string sNameG=GetName(oHenchman2);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oHenchman2,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman2);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oHenchman2,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oHenchman2));
     AssignCommand(oHenchman2,SpeakString("Stones drop from the ceiling, smashing into "+sNameG+"!"));
    }

   else
    {
     AssignCommand(oHenchman2,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oHenchman2));
     AssignCommand(oHenchman2,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oHenchman2,SpeakString("Stones drop from the ceiling, but "+sNameG+" succeeds in dodging them."));
    }
  }

 if (GetIsObjectValid(oHenchman3) && GetDistanceBetween(oPC,oHenchman3) < 5.0)
  {
   string sNameH=GetName(oHenchman3);

   if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oHenchman3,nDC,SAVING_THROW_TYPE_TRAP))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman3);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oHenchman3,4.0);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oHenchman3));
     AssignCommand(oHenchman3,SpeakString("Stones drop from the ceiling, smashing into "+sNameH+"!"));
    }

   else
    {
     AssignCommand(oHenchman3,ClearAllActions());
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oHenchman3));
     AssignCommand(oHenchman3,PlayAnimation(ANIMATION_FIREFORGET_DODGE_DUCK,1.0));
     AssignCommand(oHenchman3,SpeakString("Stones drop from the ceiling, but "+sNameH+" succeeds in dodging them."));
    }
  }

 //DestroyObject(OBJECT_SELF,6.0);
}
