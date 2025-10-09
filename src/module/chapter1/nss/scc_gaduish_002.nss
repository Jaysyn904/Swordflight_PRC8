int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oEncA=GetObjectByTag("humanoidenc101");
 object oEncB=GetObjectByTag("humanoidenc102");
 object oEncC=GetObjectByTag("humanoidenc103");

 if (GetEncounterActive(oEncA))
  return FALSE;

 if (GetEncounterActive(oEncB))
  return FALSE;

 if (GetEncounterActive(oEncC))
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"slavehead001")))
  return TRUE;

 return FALSE;
}
