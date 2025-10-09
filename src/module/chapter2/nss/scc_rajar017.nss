int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"templecup001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
