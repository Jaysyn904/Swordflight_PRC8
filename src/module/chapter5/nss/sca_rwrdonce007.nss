void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,90);
 GiveGoldToCreature(oPC,37500);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
