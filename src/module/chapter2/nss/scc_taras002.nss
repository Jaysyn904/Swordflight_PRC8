int StartingConditional()
{
 //object oPortal=GetObjectByTag("tarasportal001");
 int nClosed=GetLocalInt(GetArea(OBJECT_SELF),"PORTALCLOSE");

 if (nClosed==TRUE)
  return FALSE;

 return TRUE;
}
