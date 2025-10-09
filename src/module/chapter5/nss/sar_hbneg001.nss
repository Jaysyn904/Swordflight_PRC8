//sar_hbcold001
void main()
{
 object oPC=GetFirstPC();
 //object oZar=GetObjectByTag("zarala001");
 effect eDamage=EffectDamage(1,DAMAGE_TYPE_NEGATIVE);
 effect eDisease=EffectDisease(DISEASE_ZOMBIE_CREEP);
 effect eHeal=EffectHeal(1);
 int nDone=GetLocalInt(OBJECT_SELF,"MESSAGEDONE");
 int nRnd=Random(5)+1;
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,2);
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,3);
 object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,4);
 int nHere=GetLocalInt(OBJECT_SELF,"PCHERE");

 if (nHere==FALSE)
  return;

 if (nRnd < 2)
  return;

 if(!IsInConversation(oPC)) //GetArea(oPC)==OBJECT_SELF &&
  {
   if (GetRacialType(oPC) == RACIAL_TYPE_UNDEAD)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
    }

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oPC);
    }
  }

 if (oAnimal != OBJECT_INVALID)
  {
   if (d2()==2)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oAnimal);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oAnimal);
    }
  }

 if (oFamiliar != OBJECT_INVALID)
  {
   if (d2()==2)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oFamiliar);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oFamiliar);
    }
  }

   if (oDominated != OBJECT_INVALID)
    {
     if (d2()==2)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oDominated);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oDominated);
      }
    }

   if (oSummon != OBJECT_INVALID)
    {
     if (GetRacialType(oSummon) == RACIAL_TYPE_UNDEAD)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
      }

     else if (d2()==2)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oSummon);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oSummon);
      }
    }

   if (oHenchman1 != OBJECT_INVALID)
    {
     if (d2()==2)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman1);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oHenchman1);
      }
    }

   if (oHenchman2 != OBJECT_INVALID)
    {
     if (d2()==2)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman2);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oHenchman2);
      }
    }

   if (oHenchman3 != OBJECT_INVALID)
    {
     if (d2()==2)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman3);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oHenchman3);
      }
    }

   if (oHenchman4 != OBJECT_INVALID)
    {
     if (d2()==2)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman4);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eDisease,oHenchman4);
      }
    }

   if (nDone < 3)
    {
     FloatingTextStringOnCreature("The very air here seems tainted somehow. Staying here long is likely to be bad for the health of those not undead.",oPC,FALSE);
     SetLocalInt(OBJECT_SELF,"MESSAGEDONE",nDone+1);
    }
}
