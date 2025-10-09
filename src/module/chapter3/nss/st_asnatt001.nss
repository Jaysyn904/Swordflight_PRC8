void main()
{
 object oAsn=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (GetIsPC(oAsn))
  return;

 if (GetTag(oAsn) != "assassin201")
  return;

 SetLocalInt(oAsn,"PCTALK",2);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
