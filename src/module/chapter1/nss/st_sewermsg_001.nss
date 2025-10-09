void main()
{
 object oPC=GetEnteringObject();
 int nBonus=GetSkillRank(SKILL_LISTEN,oPC);
 int nListen=d20()+nBonus;
 int nDone=GetLocalInt(OBJECT_SELF,"CHKONCE");

 if (GetIsPC(oPC) && nListen >= 15 && nDone==FALSE)
  {
   GiveXPToCreature(oPC,12);
   AssignCommand(oPC,SpeakString("[Listen-Success] You hear a large creature stomping about in the room ahead. You should approach with care."));
  }

 SetLocalInt(OBJECT_SELF,"CHKONCE",TRUE);
}
