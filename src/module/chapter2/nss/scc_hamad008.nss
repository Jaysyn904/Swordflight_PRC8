int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oMap=GetItemPossessedBy(oPC,"swampmap001");

 if (GetIsObjectValid(oMap))
  return TRUE;

 return FALSE;
}
