void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(GetModule(),"ANIMALSECRET");
 object oNote=GetObjectByTag("wp_pl_gobladder001");
 object oTree=GetObjectByTag("pl_treedoor001");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetMapPinEnabled(oNote,1);
   SetUseableFlag(oTree,TRUE);
   SendMessageToPC(oPC,"You have learned of a hidden location.");
   SetLocalInt(GetModule(),"ANIMALSECRET",TRUE);
  }

 else
  {
   SendMessageToPC(oPC,"You have heard more of a hidden location from this animal, but it does not add much to what you already know.");
  }
}
