void main()
{
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount > 0)
  DestroyObject(OBJECT_SELF,0.1);
}
