void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SendMessageToPC(oPC,"You have found more information about the Consuming Fire Order, and contributed to the investigation into it.");
 GiveXPToCreature(oPC,nXP);
}
