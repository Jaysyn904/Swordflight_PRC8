int StartingConditional()
{
 int nRest=GetLocalInt(OBJECT_SELF,"RESTDONE");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  return FALSE;

 if (nRest > 1)
  return TRUE;

 return FALSE;
}
