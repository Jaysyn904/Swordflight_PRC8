void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have discovered that you have mysterious protectors who may save you from death.");
 GiveXPToCreature(oPC,25);
}
