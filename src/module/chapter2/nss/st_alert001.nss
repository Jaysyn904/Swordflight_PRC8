void main()
{
 object oPC=GetEnteringObject();
 int nBonus=GetSkillRank(SKILL_LISTEN,oPC);
 int nListen=d20()+nBonus;
 int nDone=GetLocalInt(OBJECT_SELF,"CHKONCE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetAlignmentGoodEvil(oPC) == ALIGNMENT_GOOD && GetAlignmentLawChaos(oPC) == ALIGNMENT_LAWFUL
          && GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
  {
   AssignCommand(oPC,ClearAllActions());
   PlaySound("gui_dm_alert");
   GiveXPToCreature(oPC,15);
   AssignCommand(oPC,SpeakString("[Detect Evil] You sense the presence of evil at work within the structure to the west. It may be worth investigating."));
  }

 else if (nListen >= 15)
  {
   AssignCommand(oPC,ClearAllActions());
   PlaySound("gui_dm_alert");
   GiveXPToCreature(oPC,15);
   AssignCommand(oPC,SpeakString("[Listen-Success] You hear some sort of commotion coming from the structure to the west. It may be worth investigating."));
  }

 SetLocalInt(OBJECT_SELF,"CHKONCE",TRUE);
}
