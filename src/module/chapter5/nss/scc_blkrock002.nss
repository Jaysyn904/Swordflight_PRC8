int StartingConditional()
{
 object oPillar=GetObjectByTag("pl_blackrock001");
 int nCheckA=GetLocalInt(oPillar,"PCTALK");
 int nCheckB=GetLocalInt(OBJECT_SELF,"ONCEDONE4");

 if (nCheckA < 4)
  return FALSE;

 if (nCheckB==FALSE)
  return TRUE;

 return FALSE;
}
