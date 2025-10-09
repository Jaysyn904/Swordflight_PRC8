void main()
{
 object oPort=GetObjectByTag("pl_rndfarmport001");

 SetLocalInt(oPort,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
