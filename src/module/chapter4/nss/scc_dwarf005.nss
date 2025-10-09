//Check if PC is a dwarf
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount != 1)
  return FALSE;

 if (GetHasFeat(FEAT_STONECUNNING,oPC))
  return TRUE;

 return FALSE;
}
