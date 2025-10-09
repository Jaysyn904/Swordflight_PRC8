void main()
{
 object oPC=GetEnteringObject();
 int nStage=GetLocalInt(OBJECT_SELF,"STAGE");
 object oIram=GetObjectByTag("iram001");

 if (!GetIsPC(oPC))
  return;

 if (nStage != 1)
  return;

 SetLocalInt(OBJECT_SELF,"STAGE",2);
 SendMessageToPC(oPC,"Mission Accomplished.");
 AddJournalQuestEntry("j_monk",9,oPC);
}
