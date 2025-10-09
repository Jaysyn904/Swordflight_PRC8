void main()
{
 object oLadder=GetObjectByTag("pl_cmnrladder001");

 SetUseableFlag(oLadder,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
