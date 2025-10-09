void main()
{
 object oTeth=GetObjectByTag("tethtoril001");

 if (GetDistanceBetween(OBJECT_SELF,oTeth) > 10.0)
  AssignCommand(oTeth,JumpToObject(OBJECT_SELF));
}
