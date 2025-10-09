void main()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALKX");

 if (nTalk < 4)
  SetLocalInt(OBJECT_SELF,"PCTALKX",nTalk+1);
}
