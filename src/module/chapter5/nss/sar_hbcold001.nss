//sar_hbcold001
void main()
{
 object oPC=GetFirstPC();
 //object oZar=GetObjectByTag("zarala001");
 effect eDamage=EffectDamage(d8(),DAMAGE_TYPE_COLD);
 int nDone=GetLocalInt(OBJECT_SELF,"MESSAGEDONE");
 int nRnd=d2();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,2);
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,3);
 object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,4);

 if (nRnd==1)
  return;

 if(GetArea(oPC)==OBJECT_SELF && !IsInConversation(oPC))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);

   if (oAnimal != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oAnimal);

   if (oFamiliar != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oFamiliar);

   if (oDominated != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oDominated);

   if (oSummon != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oSummon);

   if (oHenchman1 != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman1);

   if (oHenchman2 != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman2);

   if (oHenchman3 != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman3);

   if (oHenchman4 != OBJECT_INVALID)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman4);

   if (nDone < 2)
    {
     FloatingTextStringOnCreature("It is bitterly cold.",oPC,FALSE);
     SetLocalInt(OBJECT_SELF,"MESSAGEDONE",nDone+1);
    }
  }
}
