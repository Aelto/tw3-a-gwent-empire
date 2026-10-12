@wrapMethod(CR4HudModuleDialog)
function OnDialogOptionAccepted(index: int) {
  var accepted_choice: SSceneChoice;
  var exit_choice_index: int;

  accepted_choice = this.lastSetChoices[index];
  exit_choice_index = GA_onDialogOptionAccepted(accepted_choice, this.lastSetChoices);

  // the function above detects whether the currently selected option was the
  // AGE dialog choice. If yes, then we get the real index of the exit choice,
  // because the AGE choice is always added next to it.
  if (exit_choice_index >= 0) {
    // exit the conversation, but also start the AGE round
    index = exit_choice_index;
  }
  
  wrappedMethod(index);
}