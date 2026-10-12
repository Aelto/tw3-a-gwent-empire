use std::collections::HashMap;

use crate::ast::DefinitionVariable;
use crate::Spanned;

pub struct ProgramInformation {
  pub name: String,
  pub variables: HashMap<String, String>,
}

impl ProgramInformation {
  pub fn new(name: String) -> Self {
    Self {
      name,
      variables: HashMap::new(),
    }
  }

  pub fn register_variable(
    &mut self, name: Spanned<String>, value: Spanned<&str>,
  ) -> DefinitionVariable {
    self.variables.insert(name.to_owned(), value.inner().to_owned());

    DefinitionVariable { name, value: Spanned::new(value.to_owned(), value.span) }
  }

  pub fn get_variable(&self, key: &str) -> Option<String> {
    self.variables.get(key).cloned()
  }
}
