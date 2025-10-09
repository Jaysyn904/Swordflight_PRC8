void main()
{
 object oPC=GetPCSpeaker();

 BlackScreen(oPC);
 SendMessageToPC(oPC,"You have found some information.");
 GiveXPToCreature(oPC,100);
 FadeFromBlack(oPC,FADE_SPEED_SLOWEST);
}
