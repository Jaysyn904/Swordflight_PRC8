void main()
{
 object oPC=GetPCSpeaker();
 //int nXP=GetJournalQuestExperience("j_inasletter");

 CreateItemOnObject("inaspaper001",oPC);
 SetLocalInt(OBJECT_SELF,"QUEST",3);
}
