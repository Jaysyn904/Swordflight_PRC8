void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);

 SendMessageToPC(oPC,"You convinced the Cornugon to back down.");
 GiveXPToCreature(oPC,2000);
 SetLocalInt(oArea,"BACKDOWN",TRUE);
}
