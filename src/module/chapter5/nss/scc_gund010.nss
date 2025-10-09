int StartingConditional()
{
 int nGund=GetLocalInt(GetModule(),"GUNDQUEST");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return FALSE;

 if (nGund > 0)
  return TRUE;

 return FALSE;
}
