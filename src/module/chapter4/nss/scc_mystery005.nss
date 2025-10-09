int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"POTIONSOLD");

 if (nDone==TRUE)
  return FALSE;

 if (nGold < 999)
  return FALSE;

 return TRUE;
}
