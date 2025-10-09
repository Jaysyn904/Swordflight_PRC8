void main()
{
 object oPC=GetFirstPC();
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oPC);
 int nHere=GetLocalInt(oSelf,"PCHERE");
 vector vPC=GetPosition(oPC);
 float fHeightA=vPC.z;
 int nDamage=d4(5)+7; //d4(9)+6
 effect eCold=EffectDamage(nDamage,DAMAGE_TYPE_COLD);
 effect eVis=EffectVisualEffect(VFX_IMP_FROST_S);
 effect eSlow=EffectSlow();
 float fDur=5.0;
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 vector vAnimal=GetPosition(oAnimal);
 float fHeightB=vAnimal.z;
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 vector vFamiliar=GetPosition(oFamiliar);
 float fHeightC=vFamiliar.z;
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 1);
 vector vHench1=GetPosition(oHenchman1);
 float fHeightD=vHench1.z;
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 2);
 vector vHench2=GetPosition(oHenchman2);
 float fHeightE=vHench2.z;
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 3);
 vector vHench3=GetPosition(oHenchman3);
 float fHeightF=vHench3.z;
 object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 4);
 vector vHench4=GetPosition(oHenchman4);
 float fHeightG=vHench4.z;
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 vector vSummon=GetPosition(oSummoned);
 float fHeightH=vSummon.z;
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);
 vector vDom=GetPosition(oDominated);
 float fHeightI=vDom.z;
 object oZSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,GetObjectByTag("zarala001"));
 vector vZSum=GetPosition(oZSummon);
 float fHeightJ=vZSum.z;
 float fLine=GetLocalFloat(oArea,"MYLINE");

 if (nHere==FALSE)
  return;

 if (fHeightA < fLine) //-1, 0.1)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oPC,fDur);
   FloatingTextStringOnCreature("This icy liquid is bitterly cold.",oPC);
  }

 if (fHeightB < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oAnimal);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oAnimal);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oAnimal,fDur);
  }

 if (fHeightC < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oFamiliar,fDur);
  }

 if (fHeightD < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oHenchman1);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman1);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oHenchman1,fDur);
  }

 if (fHeightE < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oHenchman2);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman2);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oHenchman2,fDur);
  }

 if (fHeightF < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oHenchman3);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman3);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oHenchman3,fDur);
  }

 if (fHeightG < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oHenchman4);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman4);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oHenchman4,fDur);
  }

 if (fHeightH < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oSummoned);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSummoned);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oSummoned,fDur);
  }

 if (fHeightI < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oDominated);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oDominated);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oDominated,fDur);
  }

 if (fHeightJ < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oZSummon);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZSummon);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlow,oZSummon,fDur);
  }

 DelayCommand(1.5,ExecuteScript("s_cold001",oArea));
}
