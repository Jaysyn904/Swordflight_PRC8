void main()
{
 object oTeth=GetObjectByTag("tethtoril001");
 object oZar=GetObjectByTag("zarala001");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oMoveA=GetObjectByTag("wp_zarala003");
 object oMoveB=GetObjectByTag("wp_tethtoril001");
 float fDistA=GetDistanceBetween(oZar,oMoveA);
 float fDistB=GetDistanceBetween(oTeth,oMoveB);
 int nType=GetAssociateType(oZar);


 if (fQuest==3.1 && nType != ASSOCIATE_TYPE_HENCHMAN)
  {
   if (fDistA > 1.0)
    AssignCommand(oZar,ActionMoveToObject(oMoveA));

   if (fDistB > 1.0)
    AssignCommand(oTeth,ActionMoveToObject(oMoveB));
  }
}
