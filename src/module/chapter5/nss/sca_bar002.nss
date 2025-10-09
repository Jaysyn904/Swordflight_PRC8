void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("dragonblood001",oPC);
 CreateItemOnObject("x3_it_wyvernbld",oPC);
 CreateItemOnObject("x3_it_wyvernbld",oPC);
 CreateItemOnObject("x3_it_wyvernbld",oPC);
 GiveXPToCreature(oPC,120);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
