void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("x3_it_wyvernbld",oPC);
 CreateItemOnObject("x3_it_wyvernbld",oPC);
 CreateItemOnObject("x3_it_wyvernbld",oPC);
 CreateItemOnObject("x3_it_wyvernbld",oPC);
 GiveXPToCreature(oPC,80);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
