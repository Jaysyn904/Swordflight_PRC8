//Have object explode in flames upon destruction
void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 string sName=GetLocalString(OBJECT_SELF,"MYNAME");
 string sTag=GetTag(OBJECT_SELF);
 object oAux=GetNearestObjectByTag(sTag+"_aux");

 DelayCommand(1.0,SpeakString("The "+sName+" explodes in a blast of flame."));
 AssignCommand(oAux,ActionCastSpellAtLocation
 (SPELL_FIREBALL,lSelf,METAMAGIC_NONE,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));

 /*object oArea=GetArea(OBJECT_SELF);
 int nOrbdest=GetLocalInt(oArea,"ORBDEST")+1;
 SetLocalInt(oArea,"ORBDEST",nOrbdest);*/
}
