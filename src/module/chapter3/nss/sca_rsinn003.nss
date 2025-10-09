void main()
{
 object oLever=GetNearestObjectByTag("pl_rslever001");

 SetLocalInt(oLever,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
