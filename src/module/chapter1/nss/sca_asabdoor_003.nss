void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You overheard an interesting conversation.");
 GiveXPToCreature(oPC,25);
}
