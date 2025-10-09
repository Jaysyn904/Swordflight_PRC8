int StartingConditional()
{
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nDone=GetLocalInt(OBJECT_SELF,"QUESTDONE");
 object oZar=GetObjectByTag("zarala001");
 object oHenchA=GetObjectByTag("quord001");
 object oHenchB=GetObjectByTag("mazara001");
 object oHenchC=GetObjectByTag("jalkesi001");
 object oHenchD=GetObjectByTag("jalkesi001");
 object oHenchE=GetObjectByTag("korzob001");
 object oHenchF=GetObjectByTag("nierva001");
 //object oHenchG=GetObjectByTag("golemdf002");
 object oHenchH=GetObjectByTag("broadfoot001");
 object oHenchI=GetObjectByTag("broadfoot002");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (nDone==TRUE)
  return FALSE;

 if (fQuest > 3.0)
  return FALSE;

 if (nRspwn < 2)
  return FALSE;

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oHenchA)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oHenchB)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oHenchC)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oHenchD)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oHenchE)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oHenchF)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 //if (GetAssociateType(oHenchG)==ASSOCIATE_TYPE_HENCHMAN)
  //return FALSE;

 if (GetAssociateType(oHenchH)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oHenchI)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
