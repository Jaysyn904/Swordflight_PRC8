void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("duergar101");
 object oFoeB=GetObjectByTag("duergar102");
 //object oFoeC=GetObjectByTag("duergar103");
 //object oFoeD=GetObjectByTag("duergar104");
 object oFoeE=GetObjectByTag("duergar105");
 object oFoeF=GetObjectByTag("duergar106");
 //object oFoeG=GetObjectByTag("duergar107");
 object oFoeH=GetObjectByTag("duergar108");
 object oFoeI=GetObjectByTag("duergar109");
 object oFoeJ=GetObjectByTag("duergar110");
 object oFoeK=GetObjectByTag("duergar111");
 object oFoeL=GetObjectByTag("duergar112");
 object oFoeM=GetObjectByTag("duergar113");
 object oMove=GetObjectByTag("wp_duergar001");
 //object oArea=GetObjectByTag("ar_rndcave004");

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 GiveXPToCreature(oPC,400+d10());
 GiveGoldToCreature(oPC,10000);
 //SetLocalInt(oArea,"DEATHCOUNT",10);

 SetPlotFlag(oFoeA,TRUE);
 SetPlotFlag(oFoeB,TRUE);
 //SetPlotFlag(oFoeC,TRUE);
 //SetPlotFlag(oFoeD,TRUE);
 SetPlotFlag(oFoeE,TRUE);
 SetPlotFlag(oFoeF,TRUE);
 //SetPlotFlag(oFoeG,TRUE);
 SetPlotFlag(oFoeI,TRUE);
 SetPlotFlag(oFoeJ,TRUE);
 SetPlotFlag(oFoeK,TRUE);
 SetPlotFlag(oFoeL,TRUE);
 SetPlotFlag(oFoeM,TRUE);

 AssignCommand(oFoeA,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeB,ActionMoveToObject(oMove,TRUE));
 //AssignCommand(oFoeC,ActionMoveToObject(oMove,TRUE));
 //AssignCommand(oFoeD,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeE,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeF,ActionMoveToObject(oMove,TRUE));
 //AssignCommand(oFoeG,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeH,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeI,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeJ,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeK,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeL,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oFoeM,ActionMoveToObject(oMove,TRUE));

 DestroyObject(oFoeA,4.5);
 DestroyObject(oFoeB,4.5);
 //DestroyObject(oFoeC,4.5);
 //DestroyObject(oFoeD,4.5);
 DestroyObject(oFoeE,4.5);
 DestroyObject(oFoeF,4.5);
 //DestroyObject(oFoeG,4.5);
 DestroyObject(oFoeH,4.5);
 DestroyObject(oFoeI,4.5);
 DestroyObject(oFoeJ,4.5);
 DestroyObject(oFoeK,4.5);
 DestroyObject(oFoeL,4.5);
 DestroyObject(oFoeM,4.5);
}
