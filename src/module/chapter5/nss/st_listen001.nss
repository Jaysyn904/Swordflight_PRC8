void main()
{
 object oPC=GetEnteringObject();
 int nBonus=GetSkillRank(SKILL_LISTEN,oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nDC=GetLocalInt(OBJECT_SELF,"MYDC");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 string sSpeak=GetLocalString(OBJECT_SELF,"MYSPEAK");
 string sSpawn=GetLocalString(OBJECT_SELF,"MYSPWNTAG");
 string sLoc=GetLocalString(OBJECT_SELF,"MYSPWNLOC");
 location lSpawn=GetLocation(GetNearestObjectByTag(sLoc));

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if ((d20()+nBonus) < nDC)
  return;

 CreateObject(OBJECT_TYPE_PLACEABLE,sSpawn,lSpawn);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lSpawn);
 FloatingTextStringOnCreature("[Listen - Success] "+sMessage,oPC);
 GiveXPToCreature(oPC,nDC*2);
 AssignCommand(oPC,SpeakString(sSpeak));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
