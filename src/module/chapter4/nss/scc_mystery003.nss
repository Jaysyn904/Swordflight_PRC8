int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"SWORDSOLD");

 if (nDone==TRUE)
  return FALSE;

 if (nGold < 24999)
  return FALSE;

 return TRUE;
}
