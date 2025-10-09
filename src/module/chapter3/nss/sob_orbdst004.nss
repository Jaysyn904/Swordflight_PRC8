void main()
{
 object oTarget=GetFirstPC();
 object oArea=GetArea(OBJECT_SELF);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nStatus=GetLocalInt(oArea,"ORBSTAT"+sID);
 float fRange=GetDistanceBetween(oTarget,OBJECT_SELF);

 if (nStatus==0)
  return;

 if (GetArea(oTarget) != oArea)
  return;

 AssignCommand(OBJECT_SELF,ActionCastSpellAtObject(SPELL_FIRE_STORM,OBJECT_SELF,METAMAGIC_EMPOWER,TRUE));
 //AssignCommand(OBJECT_SELF,ActionCastSpellAtLocation(SPELL_FIRE_STORM,GetLocation(OBJECT_SELF),METAMAGIC_EMPOWER,TRUE));
 SpeakString("A fiery blast explodes from the crystal in the center of the room! It will be hazardous to traverse this room unless the crystal is destroyed.");
}
