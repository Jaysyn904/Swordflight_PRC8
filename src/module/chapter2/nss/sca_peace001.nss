void main()
{
 object oPC=GetPCSpeaker();
 float fCR=GetChallengeRating(OBJECT_SELF);
 int nXP=(10*FloatToInt(fCR))+75+d8(2);

 SendMessageToPC(oPC,"You resolved this situation peacefully.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"DEATHOK",0);
}
