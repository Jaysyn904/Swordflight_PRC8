int StartingConditional()
{
 string sID=GetTag(OBJECT_SELF);

 if (GetStringLeft(sID,11)=="dr_rndstart")
  return TRUE;

 return FALSE;
}
