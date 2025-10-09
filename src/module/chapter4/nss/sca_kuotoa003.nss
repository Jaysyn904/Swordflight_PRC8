void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_kuoorb");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");

 object oKuoA=GetObjectByTag("kuotoa101");
 object oKuoB=GetObjectByTag("kuotoa102");
 object oKuoC=GetObjectByTag("kuotoa103");
 object oKuoD=GetObjectByTag("kuotoa104");
 object oKuoE=GetObjectByTag("kuotoa105");
 object oKuoF=GetObjectByTag("kuotoa106");
 object oKuoG=GetObjectByTag("kuotoa107");
 object oKuoH=GetObjectByTag("kuotoa108");
 object oMove=GetObjectByTag("wp_kuomove001");

 AddJournalQuestEntry("j_kuoorb",3,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,nGold);
 SetImmortal(oKuoA,FALSE);

 SetPlotFlag(oKuoA,TRUE);
 SetPlotFlag(oKuoB,TRUE);
 SetPlotFlag(oKuoC,TRUE);
 SetPlotFlag(oKuoD,TRUE);
 SetPlotFlag(oKuoE,TRUE);
 SetPlotFlag(oKuoF,TRUE);
 SetPlotFlag(oKuoG,TRUE);
 SetPlotFlag(oKuoH,TRUE);

 AssignCommand(oKuoA,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oKuoB,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oKuoC,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oKuoD,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oKuoE,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oKuoF,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oKuoG,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oKuoH,ActionMoveToObject(oMove,TRUE));

 DestroyObject(oKuoA,4.5);
 DestroyObject(oKuoB,4.5);
 DestroyObject(oKuoC,4.5);
 DestroyObject(oKuoD,4.5);
 DestroyObject(oKuoE,4.5);
 DestroyObject(oKuoF,4.5);
 DestroyObject(oKuoG,4.5);
 DestroyObject(oKuoH,4.5);
}
