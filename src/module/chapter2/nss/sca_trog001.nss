void main()
{
 object oPC=GetPCSpeaker();
 object oTrogA=GetObjectByTag("trog101");
 object oTrogB=GetObjectByTag("trog102");
 object oTrogC=GetObjectByTag("trog103");
 object oTrogD=GetObjectByTag("trog104");
 object oTrogE=GetObjectByTag("trog105");
 object oTrogF=GetObjectByTag("trog106");
 object oTrogG=GetObjectByTag("trog107");
 object oTrogH=GetObjectByTag("trog108");

 SendMessageToPC(oPC,"You dispersed the troglodytes without a fight.");
 GiveXPToCreature(oPC,500);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AssignCommand(oTrogA,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oTrogB,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oTrogC,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oTrogD,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oTrogE,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oTrogF,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oTrogG,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oTrogH,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oTrogA,5.0);
 DestroyObject(oTrogB,5.0);
 DestroyObject(oTrogC,5.0);
 DestroyObject(oTrogD,5.0);
 DestroyObject(oTrogE,5.0);
 DestroyObject(oTrogF,5.0);
 DestroyObject(oTrogG,5.0);
 DestroyObject(oTrogH,5.0);
}
