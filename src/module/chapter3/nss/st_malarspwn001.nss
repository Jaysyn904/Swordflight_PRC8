void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oEnter=GetEnteringObject();
 location lSpwn=GetLocation(GetObjectByTag("wp_malarspwn001"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oSpeak=GetObjectByTag("pl_malarspwn001");

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oEnter) && GetAssociateType(oEnter)==ASSOCIATE_TYPE_NONE)
  return;

 AssignCommand(oSpeak,SpeakString("Now you shall meet your doom, but know you have done well to come so far."));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
 DelayCommand(0.5,ActionCreate("malarbeast001",lSpwn));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
