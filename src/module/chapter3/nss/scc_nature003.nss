int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nNat=(GetLevelByClass(CLASS_TYPE_DRUID,oPC))+(GetLevelByClass(CLASS_TYPE_RANGER,oPC));

 if (nDone==TRUE)
  return FALSE;

 if (nNat < 1)
  return FALSE;

 return TRUE;
}
