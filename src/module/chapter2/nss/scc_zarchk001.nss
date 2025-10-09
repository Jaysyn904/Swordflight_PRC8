int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 int nZar=GetLocalInt(GetModule(),"ZARALA");

 if (nZar==1 && GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
