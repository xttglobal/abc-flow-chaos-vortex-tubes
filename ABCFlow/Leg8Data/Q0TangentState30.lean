/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4983545 : ℚ) / 1152921504606846976, (4983539 : ℚ) / 1152921504606846976⟩, ⟨(-1703479 : ℚ) / 576460752303423488, (3406953 : ℚ) / 1152921504606846976⟩, ⟨(-844475 : ℚ) / 1152921504606846976, (844475 : ℚ) / 1152921504606846976⟩], ![⟨(-117504641 : ℚ) / 144115188075855872, (940037169 : ℚ) / 1152921504606846976⟩, ⟨(-304877681 : ℚ) / 576460752303423488, (609755383 : ℚ) / 1152921504606846976⟩, ⟨(-57266265 : ℚ) / 576460752303423488, (114532529 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state30, box30⟩

end ABCFlow.Leg8Tangent.Q0
