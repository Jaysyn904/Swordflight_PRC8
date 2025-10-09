void main()
{
 object oPC=GetPCSpeaker();
 int nClue=GetLocalInt(OBJECT_SELF,"CLUECHECK");

 if (nClue==0)
  {
   SendMessageToPC(oPC,"You have found a clue regarding the strange events here.");
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"CLUECHECK",1);
  }
}
