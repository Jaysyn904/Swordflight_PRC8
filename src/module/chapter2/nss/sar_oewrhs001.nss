void main()
{
 object oPC=GetEnteringObject();
 int nRnd=Random(5)+1;
 string sRnd=IntToString(nRnd);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sID="pl_wrhswgn00"+sRnd;

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SetLocalString(OBJECT_SELF,"WAGONID",sID);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
