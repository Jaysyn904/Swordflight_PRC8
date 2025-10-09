int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHeadA=GetItemPossessedBy(oPC,"rndfarmhead001"); //Bugbear Head
 object oHeadB=GetItemPossessedBy(oPC,"rndfarmhead002"); //Hobgoblin Head

 if (GetIsObjectValid(oHeadA))
  return TRUE;

 if (GetIsObjectValid(oHeadB))
  return TRUE;

 return FALSE;
}
