void main()
{
 object oPC=GetPCSpeaker();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oZar=GetObjectByTag("zarala001");
 effect eBoostA=EffectAbilityIncrease(ABILITY_STRENGTH,2);
 effect eBoostB=EffectAbilityIncrease(ABILITY_CONSTITUTION,2);
 effect eBoostC=EffectAbilityIncrease(ABILITY_DEXTERITY,2);
 effect eHeal=EffectHeal(20+d10());
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_M);
 int nDone=GetLocalInt(OBJECT_SELF,"DRINKDONE")+1;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostA,oPC,4320.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostB,oPC,4320.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostC,oPC,4320.0);

 if (GetIsObjectValid(oAnimal))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oAnimal);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostA,oAnimal,4320.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostB,oAnimal,4320.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostC,oAnimal,4320.0);
  }

if (GetIsObjectValid(oFamiliar))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oFamiliar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostA,oFamiliar,4320.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostB,oFamiliar,4320.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostC,oFamiliar,4320.0);
  }

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oZar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostA,oZar,4320.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostB,oZar,4320.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostC,oZar,4320.0);
  }

 if (nDone==1)
  GiveXPToCreature(oPC,250);

 else if (nDone==2)
  GiveXPToCreature(oPC,50);

 else if (nDone==3)
  GiveXPToCreature(oPC,10);

 else
  GiveXPToCreature(oPC,d2());

 SetLocalInt(OBJECT_SELF,"DRINKDONE",nDone);
}
