void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");

 GiveXPToCreature(oPC,nXP);
 SetLocked(OBJECT_SELF,FALSE);
 PlaySound("gui_picklockopen");
}
