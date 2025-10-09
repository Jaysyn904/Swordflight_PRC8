void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"Your explorations have uncovered something interesting.");
 GiveXPToCreature(oPC,50);
}
