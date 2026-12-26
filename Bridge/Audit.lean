module

import KGBridge

#check LeanEinstein.Stage1.potential_split
#check KleinGordonFormal.actual_real_variation
#check KGBridge.periodic_variation
#print axioms KGBridge.star_eq
#print axioms KGBridge.global_delta
#print axioms KGBridge.periodic_variation

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let idx := env.header.moduleNames.idxOf `KGBridge
  if idx >= env.header.moduleNames.size then throwError "Missing packet module"
  let names := env.header.moduleData[idx]!.constNames
  if names.isEmpty then throwError "Empty packet module"
  for name in names do
    let some info := env.find? name | throwError "Missing declaration {name}"
    if let .axiomInfo _ := info then throwError "Declared axiom {name}"
    for ax in ← Lean.collectAxioms name do
      unless [``propext, ``Classical.choice, ``Quot.sound].contains ax do
        throwError "Forbidden dependency {ax} in {name}"
  logInfo m!"KGBridge audited {names.size} declarations"
