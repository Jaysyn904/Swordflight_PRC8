void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);

 SendMessageToPC(oPC,"Fire and lightning bolts will once again regularly shoot at you while moving through the tower above.");
 SetLocalInt(oArea,"EVADEOFF",FALSE);
}
