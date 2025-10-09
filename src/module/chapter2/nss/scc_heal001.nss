//NW_IT_MEDKIT001
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oKitA=GetItemPossessedBy(oPC,"NW_IT_MEDKIT001");
 object oKitB=GetItemPossessedBy(oPC,"NW_IT_MEDKIT002");
 object oKitC=GetItemPossessedBy(oPC,"NW_IT_MEDKIT003");
 object oKitD=GetItemPossessedBy(oPC,"NW_IT_MEDKIT004");

 if (GetIsObjectValid(oKitA))
  return TRUE;

 if (GetIsObjectValid(oKitB))
  return TRUE;

 if (GetIsObjectValid(oKitC))
  return TRUE;

 if (GetIsObjectValid(oKitD))
  return TRUE;

 return FALSE;
}
