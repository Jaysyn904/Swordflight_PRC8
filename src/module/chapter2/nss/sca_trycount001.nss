void main()
{
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS")+1;

 SetLocalInt(OBJECT_SELF,"ATTEMPTS",nTry);
}
