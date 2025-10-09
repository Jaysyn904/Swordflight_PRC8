void main()
{
 int nCount=GetLocalInt(OBJECT_SELF,"HORSECOUNT");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 SetLocalInt(OBJECT_SELF,"HORSECOUNT",nCount+1);

 if (nTalk < 1)
  SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
