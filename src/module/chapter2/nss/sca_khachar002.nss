void main()
{
 object oAgent=GetObjectByTag("khachagent001");

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oAgent,"PCTALK",2);
}
