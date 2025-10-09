int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 //int nZar=GetLocalInt(GetModule(),"ZARALA"); nZar==1 &&

 if (GetAssociateType(oZar) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
