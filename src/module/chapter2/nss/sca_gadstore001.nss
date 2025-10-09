void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have taught the door warden better manners.");
 GiveXPToCreature(oPC,80);
}
