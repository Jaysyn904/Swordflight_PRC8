int StartingConditional()
{
 object oArea=GetObjectByTag("ar_udarkb006");
 int nDone=GetLocalInt(oArea,"EXPODONE");

 if (nDone==TRUE)
  return TRUE;

 return FALSE;
}
