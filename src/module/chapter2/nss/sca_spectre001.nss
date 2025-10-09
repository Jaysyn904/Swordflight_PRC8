void main()
{
 object oOrb=GetObjectByTag("pl_htorb001");

 SetLocalInt(oOrb,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
