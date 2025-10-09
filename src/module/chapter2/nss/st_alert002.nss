void main()
{
 object oPC=GetEnteringObject();
 int nBonus=GetSkillRank(SKILL_LISTEN,oPC);
 int nListen=d20()+nBonus;
 int nDone=GetLocalInt(OBJECT_SELF,"CHKONCE");

 if (GetIsPC(oPC) && nListen >= 15 && nDone==FALSE)
  {
   AssignCommand(oPC,ClearAllActions());
   PlaySound("gui_dm_alert");
   GiveXPToCreature(oPC,15);
   AssignCommand(oPC,SpeakString("[Listen-Success] You hear what is probably a golem clanking about in the room ahead. Best approach with stealth."));
  }

 SetLocalInt(OBJECT_SELF,"CHKONCE",TRUE);
}
