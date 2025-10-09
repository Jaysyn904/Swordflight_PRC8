int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oPart=GetItemPossessedBy(oPC,"machinepart"+sID);

 if (GetIsObjectValid(oPart))
  return TRUE;

 return FALSE;
}
