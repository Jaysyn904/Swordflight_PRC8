int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");

 if (GetItemPossessedBy(oPC,sItem)==OBJECT_INVALID)
  return FALSE;

 return TRUE;
}
