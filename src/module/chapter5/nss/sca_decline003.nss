void main()
{
 object oPC=GetPCSpeaker();
 int nXP=75+d10();

 SendMessageToPC(oPC,"You prudently declined to avoid meddling with magic you do not fully understand.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
