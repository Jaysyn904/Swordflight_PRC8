int StartingConditional()
{
 object oPillar=GetObjectByTag("pl_portpillar201");
 int nStatus=GetLocalInt(oPillar,"ORBSTATUS");

 if (nStatus < 4)
  return TRUE;

 return FALSE;
}
