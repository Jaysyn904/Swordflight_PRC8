void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_descamp");
 object oJump=GetObjectByTag("wp_delsherapt001");
 object oMove=GetObjectByTag("wp_delsherapt002");

 SendMessageToPC(oPC,"You have made progress in tracking and eliminating the menace threatening the desert camp.");
 GiveXPToCreature(oPC,nXP/10);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 ActionMoveToObject(oMove,TRUE);
 DelayCommand(4.9,ClearAllActions());
 DelayCommand(5.0,JumpToObject(oJump));
}
