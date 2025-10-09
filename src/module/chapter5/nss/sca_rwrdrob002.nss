void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,75+d10());
 //GiveGoldToCreature(oPC,10+d100());
 CreateItemOnObject("beholdbelt003",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
