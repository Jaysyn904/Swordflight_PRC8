void main()
{
 object oRockA=GetObjectByTag("pl_rockts103");
 int nTry=GetLocalInt(oRockA,"ATTEMPTS")+1;

 SetLocalInt(oRockA,"ATTEMPTS",nTry);
}
