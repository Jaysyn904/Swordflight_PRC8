void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(GetModule(),"MIRANIMALA");
 object oNote=GetObjectByTag("DST_pl_gobladder001");
 object oTree=GetObjectByTag("pl_treedoor001");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SetMapPinEnabled(oNote,1);
   SetUseableFlag(oTree,TRUE);
   SendMessageToPC(oPC,"You have learned of a hidden location.");
   SetLocalInt(GetModule(),"MIRANIMALA",TRUE);
  }

 else
  {
   SendMessageToPC(oPC,"You have heard more of a hidden location in the forest, but it does not add much to what you already know.");
  }
}
