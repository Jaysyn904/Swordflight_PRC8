void main()
{
 object oPC=GetLastOpenedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=GetJournalQuestExperience("j_tyrshrine");

 if (nDone==TRUE)
  return;

 SetMapPinEnabled(GetObjectByTag("wp_tyrshrine003"),1);
 SetMapPinEnabled(GetObjectByTag("wp_tyrshrine004"),1);
 AddJournalQuestEntry("j_tyrshrine",1,oPC);
 SendMessageToPC(oPC,"You have discovered something interesting.");
 GiveXPToCreature(oPC,nXP/6);

 if (GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BASTARD_SWORD,oPC)
     || GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  CreateItemOnObject("holyvengbst001");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC)
     || GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
    CreateItemOnObject("holyvengss001");

 else
  CreateItemOnObject("holyvengls001");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
