void main()
{
 object oZar=GetObjectByTag("zarala001");

 if (GetDistanceBetween(OBJECT_SELF,oZar) > 10.0)
  AssignCommand(oZar,JumpToObject(OBJECT_SELF));
}
