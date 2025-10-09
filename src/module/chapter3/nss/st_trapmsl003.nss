void main()
{
 object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1);
 string sArea=GetLocalString(OBJECT_SELF,"MYAREA");
 object oArea=GetObjectByTag(sArea);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nStatus=GetLocalInt(oArea,"ORBSTAT"+sID);
 int nField=GetLocalInt(oArea,"INFIELD"+sID);

 if (nStatus==0)
  return;

 if (nField < 1)
  return;

 AssignCommand(OBJECT_SELF,ActionCastSpellAtObject(SPELL_ISAACS_GREATER_MISSILE_STORM,oTarget,METAMAGIC_ANY,TRUE));
 DelayCommand(8.0,ExecuteScript("st_trapmsl003",OBJECT_SELF));
}
