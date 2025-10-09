int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);

 if (GetIsObjectValid(oAnimal))
  return TRUE;

 if (GetIsObjectValid(oFamiliar))
  return TRUE;

 if (GetIsObjectValid(oSummoned))
  return TRUE;

  if (GetIsObjectValid(oDominated))
  return TRUE;

 return FALSE;
}
