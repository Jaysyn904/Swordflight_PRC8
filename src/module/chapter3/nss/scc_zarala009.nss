int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"ZEKASN");
 int nConvo=GetLocalInt(OBJECT_SELF,"ZARCONV");

 if (nCount < 3)
  return FALSE;

 if (nConvo > 2)
  return FALSE;

 return TRUE;
}
