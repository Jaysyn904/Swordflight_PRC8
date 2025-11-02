void main()
{
 object oPC=GetPCSpeaker();
 int nXP=30+d6();
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"INFODONE");

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"You discovered some information.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(oArea,"INFODONE",TRUE);
  }
}
