//Check to see if PC has healing potions.
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirate") < 7)
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"NW_IT_MPOTION001")))
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"NW_IT_MPOTION020")))
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"NW_IT_MPOTION002")))
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"NW_IT_MPOTION003")))
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"NW_IT_MPOTION012")))
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"curesevpot001")))
  return FALSE;

 return TRUE;
}
