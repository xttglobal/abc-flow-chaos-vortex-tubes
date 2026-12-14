/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-1667495 : ℚ) / 144115188075855872, (6669975 : ℚ) / 576460752303423488⟩, ⟨(-2854823 : ℚ) / 576460752303423488, (2854817 : ℚ) / 576460752303423488⟩, ⟨(-260849 : ℚ) / 144115188075855872, (260849 : ℚ) / 144115188075855872⟩], ![⟨(-2586072443 : ℚ) / 1152921504606846976, (1293036245 : ℚ) / 576460752303423488⟩, ⟨(-463004915 : ℚ) / 576460752303423488, (926009849 : ℚ) / 1152921504606846976⟩, ⟨(-219163489 : ℚ) / 1152921504606846976, (109581745 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state35, box35⟩

end ABCFlow.Leg3Tangent.Q0
