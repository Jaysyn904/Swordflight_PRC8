void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_mflayer056");
 location lGasA=GetLocation(GetObjectByTag("wp_mfebrain001"));
 location lGasB=GetLocation(GetObjectByTag("wp_mfebrain002"));
 location lGasC=GetLocation(GetObjectByTag("wp_mfebrain003"));
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"****","****","****");
 object oDoorB=GetObjectByTag("dr_mflayer002");
 int nXP=GetJournalQuestExperience("j_ebrain");
 object oBrain=GetObjectByTag("pl_mfebrain001");

 ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCloud,lGasA);
 ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCloud,lGasB);
 ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eCloud,lGasC);
 DestroyObject(oDoor);
 SendMessageToPC(oPC,"Your Henchman found an indirect method to take out the Elder Brain.");
 GiveXPToCreature(oPC,nXP/3);
 SetLocalFloat(GetModule(),"MAINQUEST",2.1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetDescription(oBrain,"This was the Elder Brain ruling this Illithid stronghold. It now lies dead, the result of a deliberately induced malfunction in the various machines designed for its support.");

 if (GetIsOpen(oDoorB))
  AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
}
