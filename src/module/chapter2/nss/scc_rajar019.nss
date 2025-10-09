int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"serkscarab001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
