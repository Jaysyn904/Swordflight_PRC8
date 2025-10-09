void main()
{
 object oPC=GetPCSpeaker();
 object oSlave=OBJECT_SELF;
 object oJumpA=GetObjectByTag("wp_slavesell001");
 object oJumpB=GetObjectByTag("wp_slavesell002");

 AssignCommand(oPC,JumpToObject(oJumpA));
 AssignCommand(oSlave,JumpToObject(oJumpB));
 SetLocalInt(oSlave,"SELL",2);
}
