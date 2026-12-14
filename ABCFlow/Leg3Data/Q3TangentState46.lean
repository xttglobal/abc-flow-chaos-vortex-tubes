/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-76283335 : ℚ) / 576460752303423488, (152566797 : ℚ) / 1152921504606846976⟩, ⟨(-31061413 : ℚ) / 1152921504606846976, (7765355 : ℚ) / 288230376151711744⟩, ⟨(-12230509 : ℚ) / 576460752303423488, (12230509 : ℚ) / 576460752303423488⟩], ![⟨(-9063583789 : ℚ) / 576460752303423488, (18127167275 : ℚ) / 1152921504606846976⟩, ⟨(-1452329571 : ℚ) / 1152921504606846976, (726164775 : ℚ) / 576460752303423488⟩, ⟨(-698659545 : ℚ) / 1152921504606846976, (87332443 : ℚ) / 144115188075855872⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state46, box46⟩

end ABCFlow.Leg3Tangent.Q3
