int StartingConditional()
{
 object oArea=GetObjectByTag("ar_warquest003");
 int nCount=GetLocalInt(oArea,"KEGCOUNT");

 if (nCount==1)
  return TRUE;

 return FALSE;
}
