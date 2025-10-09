//Have object explode in a burst of negative energy upon destruction
void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 string sName=GetLocalString(OBJECT_SELF,"MYNAME");
 string sTag=GetTag(OBJECT_SELF);
 object oAux=GetNearestObjectByTag(sTag+"_aux");

 SpeakString("The "+sName+" explodes in a burst of negative energy.");
 AssignCommand(oAux,ActionCastSpellAtLocation
 (SPELL_NEGATIVE_ENERGY_BURST,lSelf,METAMAGIC_NONE,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));

 /*object oArea=GetArea(OBJECT_SELF);
 int nOrbdest=GetLocalInt(oArea,"ORBDEST")+1;
 SetLocalInt(oArea,"ORBDEST",nOrbdest);*/
}
