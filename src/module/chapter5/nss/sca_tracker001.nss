void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=60/nLevel;

 SendMessageToPC(oPC,"You have used your tracking skills to learn something.");
 GiveXPToCreature(oPC,25+nBonus);
 SetLocalInt(oArea,"TRACKDONE",TRUE);
}
