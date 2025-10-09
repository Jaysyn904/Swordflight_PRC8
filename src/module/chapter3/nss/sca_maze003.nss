void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You chose to prudently avoid meddling with magic you do not fully understand.");
 GiveXPToCreature(oPC,300);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
