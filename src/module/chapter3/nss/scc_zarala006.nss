int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"ZEKASN");
 int nConvo=GetLocalInt(OBJECT_SELF,"ZARCONV");

 if (nCount < 2)
  return FALSE;

 if (nConvo > 1)
  return FALSE;

 return TRUE;
}
