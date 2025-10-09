void main()
{
 object oPC=GetPCSpeaker();
 int nStack=2+(Random(3)+1);

 CreateItemOnObject("x1_wmgrenade001",oPC,nStack);
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
