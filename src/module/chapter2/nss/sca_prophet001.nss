void main()
{
 object oPC=GetPCSpeaker();

 //SendMessageToPC(oPC,"You managed to find some nuggets of wisdom in this man's rantings.");
 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 GiveXPToCreature(oPC,40);
}
