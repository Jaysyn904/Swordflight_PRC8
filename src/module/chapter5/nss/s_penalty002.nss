void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(oPC);
 int nHere=GetLocalInt(oArea,"PCHERE");
 effect eVis=EffectVisualEffect(VFX_IMP_HEAD_EVIL);
 int nRnd=Random(2)+1;
 effect ePenaltyA=SupernaturalEffect(EffectSpellFailure(90));
 effect ePenaltyB=SupernaturalEffect(EffectSkillDecrease(SKILL_SET_TRAP,75));
 //effect ePenaltyC=SupernaturalEffect(EffectSavingThrowDecrease(SAVING_THROW_ALL,nRnd+1));
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 1);
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 2);
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 3);
 object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 4);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);
 object oZSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,GetObjectByTag("zarala001"));

 if (nHere==FALSE)
  return;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oPC,120.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oPC,120.0);
 //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oPC,120.0);
 FloatingTextStringOnCreature("Some curse on this tomb is interfering with your ability to cast spells and use certain skills.",oPC);

 if (GetIsObjectValid(oAnimal))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oAnimal);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oAnimal,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oAnimal,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oAnimal,120.0);
  }

 if (GetIsObjectValid(oFamiliar))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oFamiliar,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oFamiliar,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oFamiliar,120.0);
  }

 if (GetIsObjectValid(oHenchman1))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman1);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oHenchman1,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oHenchman1,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oHenchman1,120.0);
  }

 if (GetIsObjectValid(oHenchman2))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman2);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oHenchman2,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oHenchman2,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oHenchman2,120.0);
  }

 if (GetIsObjectValid(oHenchman3))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman3);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oHenchman3,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oHenchman3,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oHenchman3,120.0);
  }

 if (GetIsObjectValid(oHenchman4))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHenchman4);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oHenchman4,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oHenchman4,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oHenchman4,120.0);
  }

 if (GetIsObjectValid(oSummoned))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSummoned);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oSummoned,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oSummoned,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oSummoned,120.0);
  }

  if (GetIsObjectValid(oDominated))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oDominated);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oDominated,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oDominated,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oDominated,120.0);
  }

  if (GetIsObjectValid(oZSummon))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZSummon);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,oZSummon,120.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,oZSummon,120.0);
   //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyC,oZSummon,120.0);
  }

 DelayCommand(120.5,ExecuteScript("s_penalty002",oArea));
}
