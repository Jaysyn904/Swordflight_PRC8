void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SendMessageToPC(oPC,"You have rescued Shandar from imprisonment and found some more information about the Consuming Fire Order.");
 GiveXPToCreature(oPC,nXP*4);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
