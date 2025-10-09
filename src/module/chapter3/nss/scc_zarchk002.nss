int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");

 if (GetLocalInt(oZar,"PCTALK")==1)
  return TRUE;

 return FALSE;
}
