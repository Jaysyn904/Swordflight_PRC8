void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_dryad");
 int nAlign=GetAlignmentGoodEvil(oPC);

 GiveXPToCreature(oPC,nXP/3);
 //SignalEvent(GetArea(OBJECT_SELF),EventUserDefined(101));
 SignalEvent(OBJECT_SELF,EventUserDefined(101));
 SetLocalInt(GetModule(),"DRYADQUEST",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);

 if (nAlign==ALIGNMENT_GOOD)
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
   FloatingTextStringOnCreature("Your decision has made you more evil.",oPC);
  }
}
