void main()
{
 object oPC=GetPCSpeaker();
 int nXP=30+d6();

 SendMessageToPC(oPC,"You discovered some information.");
 GiveXPToCreature(oPC,nXP);
}
