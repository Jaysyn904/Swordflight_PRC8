void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have listened to all the stories Captain Naseb has told.");
 GiveXPToCreature(oPC,50);
}
