int StartingConditional()
{
 object oPC=GetFirstPC();
 int nRep=GetReputation(OBJECT_SELF,oPC);

 if (nRep < 11)
  return FALSE;

 return TRUE;
}
