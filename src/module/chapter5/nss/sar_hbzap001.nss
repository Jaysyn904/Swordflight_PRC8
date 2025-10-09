void main()
{
 object oPC=GetFirstPC();
 //object oZar=GetObjectByTag("zarala001");
 int nHere=GetLocalInt(OBJECT_SELF,"PCHERE");
 int nDone=GetLocalInt(OBJECT_SELF,"MESSAGEDONE");
 int nRnd=Random(12)+3;
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eStrike=EffectDamage(nRnd,DAMAGE_TYPE_ELECTRICAL);
 effect eZap=EffectLinkEffects(eVis,eStrike);
 vector vPC=GetPosition(oPC);
 float fHeightA=vPC.z;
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
 //object oZSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,GetObjectByTag("zarala001"));
 //vector vZSum=GetPosition(oZSummon);
 //float fHeightJ=vZSum.z;
  float fLine=5.55;

 if (nHere==FALSE)
  return;

 if (fHeightA < fLine && d4()==4)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);

   if (nDone==FALSE)
    {
     FloatingTextStringOnCreature("It appears that bolts of lightning will regularly strike intruders into this section of the Abyss.",oPC);
     SetLocalInt(OBJECT_SELF,"MESSAGEDONE",TRUE);
    }
  }

 if (oAnimal != OBJECT_INVALID)
  {
   if (fHeightB < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oAnimal);
  }

 if (oFamiliar != OBJECT_INVALID)
  {
   if (fHeightC < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oFamiliar);
  }

 if (oHenchman1 != OBJECT_INVALID)
  {
   if (fHeightD < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman1);
  }

 if (oHenchman2 != OBJECT_INVALID)
  {
   if (fHeightE < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman2);
  }

 if (oHenchman3 != OBJECT_INVALID)
  {
   if (fHeightF < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman3);
  }

 if (oHenchman4 != OBJECT_INVALID)
  {
   if (fHeightG < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oHenchman4);
  }

 if (oSummoned != OBJECT_INVALID)
  {
   if (fHeightH < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oSummoned);
  }

 if (oDominated != OBJECT_INVALID)
  {
   if (fHeightI < fLine && d8()==8)
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oDominated);
  }
}
