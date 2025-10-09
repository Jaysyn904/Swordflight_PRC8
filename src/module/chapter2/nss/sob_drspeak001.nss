void main()
{
 object oPC=GetLastUsedBy();
 object oHran=GetObjectByTag("hrangarak001");
 object oSelf=OBJECT_SELF;
 int nAsc=GetAssociateType(oHran);
 int nSpeak=GetLocalInt(oSelf,"SPEAK");


 if (GetIsObjectValid(oHran) && !GetIsDead(oHran) && nAsc == ASSOCIATE_TYPE_HENCHMAN
     && nSpeak==1)
  {
   AssignCommand(oHran,SpeakString("We not get out that way. We go on and destroy all in path! What fools these cultists be to lock us in with them."));
   SetLocalInt(oSelf,"SPEAK",2);
  }

 else
  {
   AssignCommand(oPC,ActionExamine(oSelf));
  }
}
