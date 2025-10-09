//Check if PC is a Bard.
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLocalInt(OBJECT_SELF,"BARDDONE")==TRUE)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_BARD,oPC) >= 1)
  return TRUE;

 return FALSE;
}
