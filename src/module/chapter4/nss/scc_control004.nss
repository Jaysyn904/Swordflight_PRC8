int StartingConditional()
{
 string sCode=GetLocalString(OBJECT_SELF,"TRANSPORTSET");
 int nDone=GetLocalInt(OBJECT_SELF,"DONEA");

 if (nDone==FALSE)
  return FALSE;

 if (sCode=="801")
  return TRUE;

 return FALSE;
}
