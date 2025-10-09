void main()
{
 object oPortal=GetObjectByTag("shipportal001");

 SetLocalInt(oPortal,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
