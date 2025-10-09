int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oPaper=GetItemPossessedBy(oPC,"militarypaper001");

 if (GetIsObjectValid(oPaper))
  return TRUE;

 return FALSE;
}
