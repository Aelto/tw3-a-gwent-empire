@wrapMethod(CR4Player)
function SetGwintMinigameState(mninigame_state: EMinigameState) {
  wrappedMethod(mninigame_state);
  GA_onGwentMatchEnded(mninigame_state);
}