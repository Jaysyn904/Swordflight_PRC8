int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(oPC));
 object oMap=GetItemPossessedBy(oPC,"gobmap002");

 if (oMap==OBJECT_INVALID)
  return FALSE;

 if (sArea=="ar_rndfarm006")
  return FALSE;

 return TRUE;
}
