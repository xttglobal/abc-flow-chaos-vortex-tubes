/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-2195415870057 : ℚ) / 1152921504606846976, (2195415869767 : ℚ) / 1152921504606846976⟩, ⟨(-590802499599 : ℚ) / 576460752303423488, (1181604999181 : ℚ) / 1152921504606846976⟩, ⟨(-431908980079 : ℚ) / 1152921504606846976, (431908980065 : ℚ) / 1152921504606846976⟩], ![⟨(-13337943647233 : ℚ) / 1152921504606846976, (1667242956115 : ℚ) / 144115188075855872⟩, ⟨(-3508583522515 : ℚ) / 576460752303423488, (877145880631 : ℚ) / 144115188075855872⟩, ⟨(-2523128913629 : ℚ) / 1152921504606846976, (2523128913635 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state119, box119⟩

end ABCFlow.Leg8Tangent.Q0
