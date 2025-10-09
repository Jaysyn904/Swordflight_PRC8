void main()
{
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE")+1;

 SetLocalInt(OBJECT_SELF,"UPGRADE",nUpgrade);
}
