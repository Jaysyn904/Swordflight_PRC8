void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("ruintransportpt001");
 location lJump=GetLocation(oJump);
 object oEnc=GetObjectByTag("ghoulenc002");
 int nEnc=GetLocalInt(GetArea(OBJECT_SELF),"SETENC")+1;

 if (!GetEncounterActive(oEnc)
     && nEnc <= 3)
   {
    SetEncounterActive(TRUE,oEnc);
    SetLocalInt(GetArea(OBJECT_SELF),"SETENC",nEnc);
   }

 AssignCommand(oPC, JumpToLocation(lJump));
}
