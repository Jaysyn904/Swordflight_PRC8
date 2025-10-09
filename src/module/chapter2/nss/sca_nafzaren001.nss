void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have reconciled Captain Nafzaren to your presence.");
 GiveXPToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
