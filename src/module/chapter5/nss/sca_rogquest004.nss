void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);

 SendMessageToPC(oPC,"Destroying golems within the tower above will again prevent your progress therein.");
 SetLocalInt(oArea,"GOLEMOFF",FALSE);
}
