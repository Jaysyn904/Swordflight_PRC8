void main()
{
 object oPC=GetPCSpeaker();

 SetLocked(OBJECT_SELF,FALSE);
 PlaySound("gui_picklockopen");
 GiveXPToCreature(oPC,150);
}
