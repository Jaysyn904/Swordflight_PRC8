void main()
{
 object oJal=GetObjectByTag("jalar001");
 int nAsc=GetAssociateType(oJal);
 float fDist=GetDistanceBetween(OBJECT_SELF,oJal);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsObjectValid(oJal) && !GetIsDead(oJal) && nAsc==ASSOCIATE_TYPE_HENCHMAN && fDist < 15.0 && nDone==FALSE)
  {
   AssignCommand(oJal,SpeakString("We have some healing materials stored there. Feel free to take any you think would be helpful."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
