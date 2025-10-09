int StartingConditional()
{
 object oPillar=GetObjectByTag("pl_blackrock001");
 int nCheck=GetLocalInt(oPillar,"PCTALK");

 if (nCheck==1)
  return TRUE;

 if (nCheck==2)
  return TRUE;

 return FALSE;
}
