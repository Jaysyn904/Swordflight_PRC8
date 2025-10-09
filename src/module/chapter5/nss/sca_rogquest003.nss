void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);

 SendMessageToPC(oPC,"You will now be able to progress through the tower above regardless of whether any golems within have been destroyed.");
 SetLocalInt(oArea,"GOLEMOFF",TRUE);
}
