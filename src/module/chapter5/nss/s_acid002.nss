//s_acid001
void main()
{
 object oPC=GetFirstPC();
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oPC);
 int nHere=GetLocalInt(oSelf,"PCHERE");
 vector vPC=GetPosition(oPC);
 float fHeightA=vPC.z;
 effect eAcid=EffectDamage(d4(2),DAMAGE_TYPE_ACID);
 effect ePoison=EffectPoison(POISON_PURPLE_WORM_POISON);
 effect eVis=EffectVisualEffect(VFX_IMP_ACID_S);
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

 if (fHeightA < fLine) //0.100000001490116)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   FloatingTextStringOnCreature("This liquid is highly toxic.",oPC);
  }

 if (fHeightB < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oAnimal);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oAnimal);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oAnimal);
  }

 if (fHeightC < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oFamiliar);
  }

 if (fHeightD < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oHenchman1);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oHenchman1);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman1);
  }

 if (fHeightE < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oHenchman2);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oHenchman2);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman2);
  }

 if (fHeightF < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oHenchman3);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oHenchman3);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman3);
  }

 if (fHeightG < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oHenchman4);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oHenchman4);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman4);
  }

 if (fHeightH < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oSummoned);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oSummoned);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSummoned);
  }

 if (fHeightI < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oDominated);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oDominated);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oDominated);
  }

 if (fHeightJ < fLine)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oZSummon);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oZSummon);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZSummon);
  }

 DelayCommand(1.5,ExecuteScript("s_acid002",oArea));
}
