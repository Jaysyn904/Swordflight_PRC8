void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_deva");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  SetLocalInt(OBJECT_SELF,"PCTALK",1);

 object oReward=CreateItemOnObject("holyvengmace001",oPC);
 SetIdentified(oReward,TRUE);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(GetModule(),"TELUMAR",3);
}
