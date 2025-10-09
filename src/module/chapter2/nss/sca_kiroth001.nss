void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have gained knowledge about bardic pursuits.");
 GiveXPToCreature(oPC,200);
 SetLocalInt(OBJECT_SELF,"BARDDONE",TRUE);
}
