void main()
{
 object oPC=GetClickingObject();
 object oHran=GetObjectByTag("hrangarak001");
 int nAsc=GetAssociateType(oHran);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bborcA");


 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oHran) && !GetIsDead(oHran) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
  ExecuteScript("nw_g0_transition",OBJECT_SELF);

 else if (nJournal==1)
  AssignCommand(oPC,SpeakString("You should have Hrangarak with you when going this way."));

 else if (nJournal > 1)
  ExecuteScript("nw_g0_transition",OBJECT_SELF);

 else
  AssignCommand(oPC,SpeakString("The corridor ahead is partially collapsed and not too stable. You decide that in the absence of some specific reason for going this way it is best avoided."));
}
