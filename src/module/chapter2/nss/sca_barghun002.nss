void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"DONEB");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,50);
   SendMessageToPC(oPC,"You have gained Barazh's trust sufficiently that he is willing to tell more personal details of his background.");
   SetLocalInt(OBJECT_SELF,"DONEB",TRUE);
  }
}
