void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You acted prudently to eliminate a potential threat.");
 GiveXPToCreature(oPC,440+d10(2));
}
