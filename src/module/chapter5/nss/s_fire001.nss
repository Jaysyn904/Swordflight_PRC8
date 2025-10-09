void main()
{
 object oPC=GetFirstPC();
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oPC);
 int nHere=GetLocalInt(oSelf,"PCHERE");
 vector vPC=GetPosition(oPC);
 float fHeightA=vPC.z;
 int nDamage=d4(9)+6; //d4(8), d4(10)+8
 effect eFire=EffectDamage(nDamage,DAMAGE_TYPE_FIRE);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_S);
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
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   FloatingTextStringOnCreature("The heat of the lava burns as you move through it.",oPC);
  }

 if (fHeightB < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oAnimal);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oAnimal);
  }

 if (fHeightC < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oFamiliar);
  }

 if (fHeightD < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oHenchman1);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman1);
  }

 if (fHeightE < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oHenchman2);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman2);
  }

 if (fHeightF < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oHenchman3);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman3);
  }

 if (fHeightG < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oHenchman4);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman4);
  }

 if (fHeightH < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oSummoned);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSummoned);
  }

 if (fHeightI < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oDominated);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oDominated);
  }

 if (fHeightJ < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oZSummon);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZSummon);
  }

 DelayCommand(1.5,ExecuteScript("s_fire001",oArea));
}
