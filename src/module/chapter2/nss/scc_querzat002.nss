int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC23");
 int nBD=GetLocalInt(OBJECT_SELF,"BELLADONNA");

 if (nBD==TRUE)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
