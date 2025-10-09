int StartingConditional()
{
 object oJal=GetObjectByTag("jalar001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  return FALSE;

 if (!GetIsObjectValid(oJal))
  return TRUE;

 if (GetIsDead(oJal))
  return TRUE;

 return FALSE;
}
