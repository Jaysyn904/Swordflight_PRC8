int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"basiliskeye001");
 int nBE=GetLocalInt(OBJECT_SELF,"BASILISKEYE");

 if (nBE==TRUE)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
