//User-Defined Event for Umber Hulk

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eVis=EffectVisualEffect(VFX_COM_CHUNK_STONE_SMALL);
 location lSelf=GetLocation(OBJECT_SELF);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
  PlaySound("as_na_rockcavsm2");
 }
}
