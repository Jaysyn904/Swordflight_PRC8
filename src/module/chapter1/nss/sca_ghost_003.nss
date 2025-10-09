void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"Your patience has been rewarded.");
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
