int StartingConditional()
{
 object oAnvil=GetNearestObjectByTag("pl_cftanvil001");
 int nTalk=GetLocalInt(oAnvil,"PCTALK");

 if (nTalk==2)
  return TRUE;

 return FALSE;
}
