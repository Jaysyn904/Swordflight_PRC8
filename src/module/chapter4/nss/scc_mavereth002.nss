int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"nw_it_msmlmisc25");
 int nSI=GetLocalInt(OBJECT_SELF,"SLIMEICHOR");

 if (nSI==TRUE)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
