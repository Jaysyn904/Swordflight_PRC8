void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,75);
 CreateItemOnObject("firesummon001",oPC,1);
 SetLocalInt(OBJECT_SELF,"REWARD",TRUE);
}
