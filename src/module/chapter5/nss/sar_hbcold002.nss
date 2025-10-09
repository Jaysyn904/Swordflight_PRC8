//sar_hbcold001
void main()
{
 object oPC=GetFirstPC();
 //object oZar=GetObjectByTag("zarala001");
 int nRndA=Random(8)+2;
 int nRndB=Random(13)+2;
 effect eDamage=EffectDamage(nRndA,DAMAGE_TYPE_COLD);
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eStrike=EffectDamage(nRndB,DAMAGE_TYPE_ELECTRICAL);
 effect eZap=EffectLinkEffects(eVis,eStrike);
 int nDone=GetLocalInt(OBJECT_SELF,"MESSAGEDONE");
 int nRndC=d2();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,2);
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,3);
 object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC,4);

 if (nRndC==1)
  return;

 if(GetArea(oPC)==OBJECT_SELF && !IsInConversation(oPC))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);

   if (d3()==3)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);

     if (nDone < 2)
      {
       FloatingTextStringOnCreature("Bolts of lightning strike in the midst of a blizzard. The weather in the Abyss can be quite unpleasant.",oPC);
      }
    }

   if (oAnimal != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oAnimal);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oAnimal);
    }

   if (oFamiliar != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oFamiliar);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oFamiliar);
    }

   if (oDominated != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oDominated);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oDominated);
    }

   if (oSummon != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oSummon);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oSummon);
    }

   if (oHenchman1 != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman1);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman1);
    }

   if (oHenchman2 != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman2);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman2);
    }

   if (oHenchman3 != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman3);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman3);
    }

   if (oHenchman4 != OBJECT_INVALID)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oHenchman4);

     if (d4()==3)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman4);
    }


   if (nDone < 2)
    {
     FloatingTextStringOnCreature("It is bitterly cold.",oPC,FALSE);
     SetLocalInt(OBJECT_SELF,"MESSAGEDONE",nDone+1);
    }
  }
}
