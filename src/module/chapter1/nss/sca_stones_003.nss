void main()
{
 int nAttempts=GetLocalInt(OBJECT_SELF,"ATTEMPTS")+1;

 SetLocalInt(OBJECT_SELF,"ATTEMPTS",nAttempts);
}
