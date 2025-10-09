int StartingConditional()
{
 object oDoor=GetObjectByTag("pl_rogquest001");
 int nSet=GetLocalInt(oDoor,"PCTALK");

 if (nSet==0)
  return TRUE;

 return FALSE;
}
