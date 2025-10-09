int StartingConditional()
{
 string sCode=GetLocalString(OBJECT_SELF,"TRANSPORTSET");

 if (sCode=="801")
  return TRUE;

 return FALSE;
}
