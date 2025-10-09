void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);

 SendMessageToPC(oPC,"Now you can move through the tower above without fear that you or any companions will regularly have fire and lightning bolts shot at you.");
 SetLocalInt(oArea,"EVADEOFF",TRUE);
}
