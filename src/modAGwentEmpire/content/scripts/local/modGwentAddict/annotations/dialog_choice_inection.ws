@wrapMethod(CR4HudModuleDialog)
function SendDialogChoicesToUI(
  choices: array<SSceneChoice>,
  allowContentMissingDialog: bool
) {
  GA_injectGwentDialogOption(choices);
  wrappedMethod(choices, allowContentMissingDialog);
}