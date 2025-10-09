int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"NW_IT_GEM005");
 int nGem=GetLocalInt(OBJECT_SELF,"DIAMOND");

 if (nGem==TRUE)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
