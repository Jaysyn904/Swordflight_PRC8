int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"displacehide001");
 int nDH=GetLocalInt(OBJECT_SELF,"DISPLACEHIDE");

 if (nDH==TRUE)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
