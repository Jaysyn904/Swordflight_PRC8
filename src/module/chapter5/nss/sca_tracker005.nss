void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=40/nLevel;

 SendMessageToPC(oPC,"Your companion's tracking skills have provided some information.");
 GiveXPToCreature(oPC,5+nBonus);
 SetLocalInt(oArea,"TRACKDONE",TRUE);
}
