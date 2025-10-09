int StartingConditional()
{
 object oPC=GetFirstPC();
 int nRep=GetReputation(OBJECT_SELF,oPC);
 int ndr = d2(1);

 if (ndr > 1)
   return FALSE;

 if (nRep < 11)
  return FALSE;

 return TRUE;
}
