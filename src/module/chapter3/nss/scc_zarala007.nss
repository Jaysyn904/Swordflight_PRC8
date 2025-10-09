int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"ZEKASN");
 int nConvo=GetLocalInt(OBJECT_SELF,"ZARCONV");

 if (nCount < 4)
  return FALSE;

 if (nConvo > 3)
  return FALSE;

 return TRUE;
}
