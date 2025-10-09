int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"ZEKASN");
 int nConvo=GetLocalInt(OBJECT_SELF,"ZARCONV");

 if (nCount < 1)
  return FALSE;

  if (nConvo > 4)
  return FALSE;

 return TRUE;
}
