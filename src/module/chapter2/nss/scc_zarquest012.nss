int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItemA=GetItemPossessedBy(oPC,"lute001");
 object oItemB=GetItemPossessedBy(oPC,"quartzblue001");
 object oItemC=GetItemPossessedBy(oPC,"X3_IT_WYVERNBLD");

 if (!GetIsObjectValid(oItemA))
  return FALSE;

 if (!GetIsObjectValid(oItemB))
  return FALSE;

 if (!GetIsObjectValid(oItemC))
  return FALSE;

 return TRUE;
}

