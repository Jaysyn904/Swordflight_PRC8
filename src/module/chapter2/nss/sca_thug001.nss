void main()
{
 object oPC=GetPCSpeaker();
 object oThugA=OBJECT_SELF;
 object oThugB=GetObjectByTag("thugA102");
 object oThugC=GetObjectByTag("thugA103");
 object oThugD=GetObjectByTag("thugA104");
 object oThugE=GetObjectByTag("thugA105");

 AssignCommand(oThugA,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oThugA,4.0);
 AssignCommand(oThugB,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oThugB,4.0);
 AssignCommand(oThugC,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oThugC,4.0);
 AssignCommand(oThugD,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oThugD,4.0);
 AssignCommand(oThugE,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oThugE,4.0);
 GiveXPToCreature(oPC,250);
 SendMessageToPC(oPC,"You have scared these thugs into letting you be.");
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
