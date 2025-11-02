void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=120/nLevel; //60

 SendMessageToPC(oPC,"You have used your tracking skills to learn something.");
 GiveXPToCreature(oPC,25+nBonus+d6());
 SetLocalInt(oArea,"TRACKDONE",TRUE);
}
