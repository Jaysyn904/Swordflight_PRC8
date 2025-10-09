void main()
{
 object oPC=GetPCSpeaker();
 int nXP=200+d10(2);

 SendMessageToPC(oPC,"You prudently declined to avoid meddling with magic you do not fully understand.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
