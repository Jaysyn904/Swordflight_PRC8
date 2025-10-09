void main()
{
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS")+1;
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SetLocalInt(OBJECT_SELF,"ATTEMPTS",nTry);

 if (nTry > 1 && nXP > 1)
  {
   SetLocalInt(OBJECT_SELF,"MYXP",nXP/2);
  }
}
