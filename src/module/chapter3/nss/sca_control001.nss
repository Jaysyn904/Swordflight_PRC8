void main()
{
 object oPC=GetPCSpeaker();
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);
 effect eHit=EffectDamage(d6()+1);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=25*nTry;
 int nXP=150-nPenalty;

 SetLocked(oDoor,FALSE);
 AssignCommand(oDoor,ActionOpenDoor(oDoor));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
