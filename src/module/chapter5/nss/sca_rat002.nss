void main()
{
 object oPC=GetPCSpeaker();
 object oRatA=GetObjectByTag("candlerat101");
 object oRatB=GetObjectByTag("candlerat102");
 object oRatC=GetObjectByTag("candlerat103");
 object oRatD=GetObjectByTag("candlerat104");
 object oRatE=GetObjectByTag("candlerat105");
 object oMove=GetObjectByTag("wp_candlerat001");

 SetPlotFlag(oRatA,TRUE);
 SetPlotFlag(oRatB,TRUE);
 SetPlotFlag(oRatC,TRUE);
 SetPlotFlag(oRatD,TRUE);
 SetPlotFlag(oRatE,TRUE);
 SetLocalInt(oRatA,"PCTALK",1);
 SetLocalInt(oRatB,"PCTALK",1);
 SetLocalInt(oRatC,"PCTALK",1);
 SetLocalInt(oRatD,"PCTALK",1);
 SetLocalInt(oRatE,"PCTALK",1);
 AssignCommand(oRatA,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oRatB,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oRatC,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oRatD,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oRatE,ActionMoveToObject(oMove,TRUE));
 DestroyObject(oRatA,4.5);
 DestroyObject(oRatB,4.5);
 DestroyObject(oRatC,4.5);
 DestroyObject(oRatD,4.5);
 DestroyObject(oRatE,4.5);
 AddJournalQuestEntry("j_reevor",2,oPC);
 SendMessageToPC(oPC,"You convinced the rats to leave peacefully.");
 GiveXPToCreature(oPC,50);
 SetLocalInt(GetModule(),"RATDEPART",TRUE);
}
