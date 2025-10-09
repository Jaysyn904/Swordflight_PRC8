void main()
{
 object oPC=GetPCSpeaker();

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 GiveXPToCreature(oPC,75);
}
