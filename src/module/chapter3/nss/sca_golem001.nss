void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("zarala001");
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"GOLEMDONE");
 int nXP=GetLocalInt(oArea,"DGOLEMXP");

 if (nDone==TRUE)
  return;

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
  {
   AssignCommand(oHenchA,JumpToObject(oPC));
  }

 SendMessageToPC(oPC,"Since you are a dwarf, this golem does not recognize you as an intruder.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(oArea,"GOLEMDONE",TRUE);
}
