void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have rescued Zarala");
 GiveXPToCreature(oPC,50);
}
