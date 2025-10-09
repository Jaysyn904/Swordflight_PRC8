//NW_IT_MPOTION009: Bless

void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("nw_it_mpotion009",oPC);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
