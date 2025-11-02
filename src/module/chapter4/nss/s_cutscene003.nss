void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetFirstPC();
 object oCutA=GetObjectByTag("wp_lolth010");
 object oArea=GetArea(oCutA);
 int nDone=GetLocalInt(oArea,"CUTDONE");
 object oDrider=GetNearestObjectByTag("drider007",oCutA);
 object oMonster=GetNearestObjectByTag("drider008",oCutA);
 location lSpwnA=GetLocation(GetObjectByTag("wp_lolth013"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_lolth014"));
 location lSpwnC=GetLocation(oCutA);
 location lMoveA=GetLocation(GetObjectByTag("wp_dr_udarkd029"));
 location lMoveB=GetLocation(GetObjectByTag("wp_lolth012"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 object oZar=GetObjectByTag("zarala001");
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 object oDoor=GetObjectByTag("dr_udarkd030");

 if (nDone==2)
  return;

 FloatingTextStringOnCreature("Rather than his curse being undone, it seems it has been intensified, with the powerful drider being transformed fully into a monstrous spider.",oPC);

 if (GetIsObjectValid(oDrider))
  DestroyObject(oDrider);

 if (GetDistanceBetween(oCutA,oMonster) > 12.00)
  AssignCommand(oMonster,JumpToLocation(lSpwnC));

 SetIsTemporaryEnemy(oPC,oMonster);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 DelayCommand(2.5,ActionCreate("marilith001",lSpwnA));
 DelayCommand(2.5,ActionCreate("glabrezu002",lSpwnB));
 AssignCommand(oDoor,ActionCloseDoor(oDoor));
 DelayCommand(1.5,SetLocked(oDoor,TRUE));

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(oZar,oPC) > 8.0)
  AssignCommand(oZar,JumpToLocation(lMoveB));

 if (GetIsObjectValid(oAnimal) && GetDistanceBetween(oAnimal,oPC) > 8.0)
  AssignCommand(oAnimal,JumpToLocation(lMoveA));

 if (GetIsObjectValid(oFamiliar) && GetDistanceBetween(oFamiliar,oPC) > 8.0)
  AssignCommand(oFamiliar,JumpToLocation(lMoveA));

 if (GetIsObjectValid(oSummoned) && GetDistanceBetween(oSummoned,oPC) > 8.0)
   AssignCommand(oSummoned,JumpToLocation(lMoveA));

 if (GetIsObjectValid(oDominated) && GetDistanceBetween(oDominated,oPC) > 8.0)
  AssignCommand(oDominated,JumpToLocation(lMoveA));

 SetLocalInt(oArea,"CUTDONE",2);
}
