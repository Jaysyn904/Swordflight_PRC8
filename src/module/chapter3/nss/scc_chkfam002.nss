int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWiz=GetLevelByClass(CLASS_TYPE_WIZARD,oPC);
 int nSorc=GetLevelByClass(CLASS_TYPE_SORCERER,oPC);
 int nDrd=GetLevelByClass(CLASS_TYPE_DRUID,oPC);
 int nRng=GetLevelByClass(CLASS_TYPE_RANGER,oPC);
 int nClass=nWiz+nSorc+nDrd;

 if (nClass >= 1)
  return FALSE;

 if (nRng >= 6)
  return FALSE;

 return TRUE;
}
