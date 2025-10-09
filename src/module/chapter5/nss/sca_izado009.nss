void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");

 SetLocalFloat(oMod,"MAINQUEST",fQuest+0.1);
 AddJournalQuestEntry("j_calimreturn",1,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",5);
}
