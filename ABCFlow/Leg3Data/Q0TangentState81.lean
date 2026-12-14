/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-88355570661 : ℚ) / 1152921504606846976, (44177785221 : ℚ) / 576460752303423488⟩, ⟨(-38463615727 : ℚ) / 1152921504606846976, (38463615715 : ℚ) / 1152921504606846976⟩, ⟨(-26698046093 : ℚ) / 576460752303423488, (26698046101 : ℚ) / 576460752303423488⟩], ![⟨(-419075977057 : ℚ) / 576460752303423488, (838151954879 : ℚ) / 1152921504606846976⟩, ⟨(-344306496973 : ℚ) / 1152921504606846976, (344306496979 : ℚ) / 1152921504606846976⟩, ⟨(-477005355691 : ℚ) / 1152921504606846976, (119251338923 : ℚ) / 288230376151711744⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state81, box81⟩

end ABCFlow.Leg3Tangent.Q0
