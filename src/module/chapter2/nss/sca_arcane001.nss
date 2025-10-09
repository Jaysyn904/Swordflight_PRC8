void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have increased your magical knowledge.");
 GiveXPToCreature(oPC,150);
}
