int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"devrbrain001");
 int nDB=GetLocalInt(OBJECT_SELF,"DEVRBRAIN");

 if (nDB==TRUE)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
