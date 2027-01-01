import Lake
open Lake DSL

package «LeanKleinGordonDerivation» where

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.37.0"

require TauCeti from git
  "https://github.com/TauCetiProject/TauCeti" @ "8da081f38942c3b2b4930ac863f772106d6ef9d8"

@[default_target]
lean_lib KleinGordonFormal
