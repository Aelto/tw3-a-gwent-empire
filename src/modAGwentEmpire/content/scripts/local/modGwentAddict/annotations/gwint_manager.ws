@wrapMethod(CR4GwintManager)
function GetCurrentAIDeck(): SDeckDefinition {
  if (this.selectedEnemyDeck == 'AGwentEmpireCustomDeck') {
    return GA_onCustomGwentStarted(this);
  }

  return wrappedMethod();
}

@wrapMethod(CR4GwintManager)
function SetEnemyDeck(deckname: name) {
  if (deckname == 'AGwentEmpireCustomDeck') {
	  this.selectedEnemyDeck = 'AGwentEmpireCustomDeck';
	
	  return;
	}

  wrappedMethod(deckname);
}