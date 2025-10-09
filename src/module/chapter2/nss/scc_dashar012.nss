int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"mejhead001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
