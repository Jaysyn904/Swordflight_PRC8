void main()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
