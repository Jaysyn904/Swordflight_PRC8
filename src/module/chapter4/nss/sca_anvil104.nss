void main()
{
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE");
 string sUpgrade;
 string sAmmo;

 if (nUpgrade > 10)
  sUpgrade=IntToString(10);
 else
  sUpgrade=IntToString(nUpgrade);

 if (nAmmo > 10)
  sAmmo=IntToString(10);
 else
  sAmmo=IntToString(nAmmo);

 SetCustomToken(403,sUpgrade);
 SetCustomToken(404,sAmmo);
}
