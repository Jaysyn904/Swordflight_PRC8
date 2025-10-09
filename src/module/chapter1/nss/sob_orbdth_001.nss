void main()
{
 object oArea=GetArea(OBJECT_SELF);
 int nOrbdest=GetLocalInt(oArea,"ORBDEST")+1;
 location lOrb=GetLocation(OBJECT_SELF);
 string sTag=GetStringRight(GetTag(OBJECT_SELF),3);
 object oAux=GetNearestObjectByTag("orbaux"+sTag);

 SetLocalInt(oArea,"ORBDEST",nOrbdest);
 SpeakString("The orb explodes in a blast of negative energy.");
 AssignCommand(oAux,ActionCastSpellAtLocation
 (SPELL_NEGATIVE_ENERGY_BURST,lOrb,METAMAGIC_NONE,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));
}
