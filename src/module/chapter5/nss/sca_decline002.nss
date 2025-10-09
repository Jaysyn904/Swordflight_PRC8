void main()
{
 object oPC=GetPCSpeaker();
 int nXP=150;

 SendMessageToPC(oPC,"You prudently declined to avoid meddling with magic you do not fully understand.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
