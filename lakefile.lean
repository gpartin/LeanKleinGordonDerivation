import Lake
open Lake DSL

package «LeanKleinGordonDerivation» where

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib KleinGordonFormal

lean_lib Challenge
lean_lib Solution
