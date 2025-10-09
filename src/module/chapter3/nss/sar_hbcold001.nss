void main()
{
 object oPC=GetFirstPC();
 object oZar=GetObjectByTag("zarala001");
 effect eDamage=EffectDamage(d8(),DAMAGE_TYPE_COLD);
 int nDone=GetLocalInt(OBJECT_SELF,"MESSAGEDONE");
 int nRnd=d2();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);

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

   if (nDone < 2)
    {
     FloatingTextStringOnCreature("It is bitterly cold.",oPC,FALSE);
     SetLocalInt(OBJECT_SELF,"MESSAGEDONE",nDone+1);
    }
  }

 if (GetArea(oZar)==OBJECT_SELF && GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oZar);
  }
}
