int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oPartA=GetItemPossessedBy(oPC,"truthseal002");
 object oPartB=GetItemPossessedBy(oPC,"truthseal003");
 object oPartC=GetItemPossessedBy(oPC,"truthseal004");
 object oPartD=GetItemPossessedBy(oPC,"truthseal005");

 if (!GetIsObjectValid(oPartA))
  return FALSE;

 if (!GetIsObjectValid(oPartB))
  return FALSE;

 if (!GetIsObjectValid(oPartC))
  return FALSE;

 if (!GetIsObjectValid(oPartD))
  return FALSE;

 return TRUE;
}
