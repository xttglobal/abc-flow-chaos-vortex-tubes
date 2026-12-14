/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-516234042835 : ℚ) / 1152921504606846976, (258117020985 : ℚ) / 576460752303423488⟩, ⟨(-59040978545 : ℚ) / 576460752303423488, (7380122317 : ℚ) / 72057594037927936⟩, ⟨(-28434269627 : ℚ) / 576460752303423488, (56868539263 : ℚ) / 1152921504606846976⟩], ![⟨(-4729260429651 : ℚ) / 1152921504606846976, (2364630216387 : ℚ) / 576460752303423488⟩, ⟨(-943500887455 : ℚ) / 1152921504606846976, (235875221865 : ℚ) / 288230376151711744⟩, ⟨(-215115553849 : ℚ) / 576460752303423488, (215115553847 : ℚ) / 576460752303423488⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state101, box101⟩

end ABCFlow.Leg3Tangent.Q0
