void main()
{
 object oPC=GetPCSpeaker();
 int nBandit=GetLocalInt(GetModule(),"BANDITDEFEAT");

 GiveXPToCreature(oPC,15);
//AssignCommand(OBJECT_SELF,ActionMoveAwayFromObject(oPC,FALSE,20.0));
 SetPlotFlag(OBJECT_SELF,TRUE);
 AssignCommand(OBJECT_SELF,ActionMoveToObject(GetObjectByTag("BBDoor02"),TRUE,1.0));
 DestroyObject(OBJECT_SELF,5.0);
 SetLocalInt(GetModule(),"BANDITDEFEAT",nBandit+1);
}
