/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-61318337 : ℚ) / 576460752303423488, (122636855 : ℚ) / 1152921504606846976⟩, ⟨(-25189381 : ℚ) / 1152921504606846976, (25189381 : ℚ) / 1152921504606846976⟩, ⟨(-19127443 : ℚ) / 1152921504606846976, (19127443 : ℚ) / 1152921504606846976⟩], ![⟨(-15294305281 : ℚ) / 1152921504606846976, (1911788183 : ℚ) / 144115188075855872⟩, ⟨(-1362713083 : ℚ) / 1152921504606846976, (340678273 : ℚ) / 288230376151711744⟩, ⟨(-77268987 : ℚ) / 144115188075855872, (77268987 : ℚ) / 144115188075855872⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state45, box45⟩

end ABCFlow.Leg3Tangent.Q1
