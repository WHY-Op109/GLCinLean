/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public meta import Lean

/-!
# The attributes `placeholder` and `counterexample`

`@[placeholder]` marks a declaration that stands for an object of the GLC statement that is not
defined yet: an `opaque` constant, a definition or structure built over one, or a definition whose
value is an arbitrary choice. Placeholders appear only in `GLCinLean/Statement/`, never in the
library, so that a statement resting on them is never mistaken for a finished one.

`@[counterexample]` marks a theorem that refutes a false claim of a paper on a concrete object.
`tools/check-declarations.lean` checks that such a theorem has no hypotheses and that its proof
uses no junk value.
-/

public meta section

open Lean

/-- `@[placeholder]` marks a declaration that stands for a not-yet-defined object of the GLC
statement. -/
initialize placeholderAttr : TagAttribute ←
  registerTagAttribute `placeholder "marks a not-yet-defined object of the GLC statement"

/-- `@[counterexample]` marks a theorem that refutes a false claim of a paper on a concrete
object. -/
initialize counterexampleAttr : TagAttribute ←
  registerTagAttribute `counterexample "marks a Lean counterexample to a false claim of a paper"

end
