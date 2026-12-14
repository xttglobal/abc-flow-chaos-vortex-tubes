/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-55923769295 : ℚ) / 144115188075855872, (55923769323 : ℚ) / 144115188075855872⟩, ⟨(-8705267323 : ℚ) / 18014398509481984, (557137108673 : ℚ) / 1152921504606846976⟩, ⟨(-231795150973 : ℚ) / 576460752303423488, (57948787739 : ℚ) / 144115188075855872⟩], ![⟨(-1496154621877 : ℚ) / 576460752303423488, (2992309244119 : ℚ) / 1152921504606846976⟩, ⟨(-3383087658383 : ℚ) / 1152921504606846976, (3383087658387 : ℚ) / 1152921504606846976⟩, ⟨(-85206294987 : ℚ) / 36028797018963968, (2726601439605 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state112, box112⟩

end ABCFlow.Leg8Tangent.Q3
