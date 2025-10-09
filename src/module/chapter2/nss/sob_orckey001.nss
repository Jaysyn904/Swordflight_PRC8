void main()
{
 int nCount=GetLocalInt(GetModule(),"ORCKEY")+1;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (nCount==1)
  {
   CreateItemOnObject("premboots002");
  }

 else if (nCount==2)
  {
   CreateItemOnObject("orckey001");
   CreateItemOnObject("vigrune001");
  }

 SetLocalInt(GetModule(),"ORCKEY",nCount);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
