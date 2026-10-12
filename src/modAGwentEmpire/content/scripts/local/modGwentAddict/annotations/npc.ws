@addField(CNewNPC)
saved var GA_deck_identifier: GA_DeckIdentifier;

@wrapMethod(CNewNPC)
function OnInteraction(actionName: string, activator: CEntity) {
  GA_npcOnInteraction(actionName, activator, this);

  return wrappedMethod(actionName, activator);
}