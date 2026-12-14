/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-226271 : ℚ) / 288230376151711744, (226273 : ℚ) / 288230376151711744⟩, ⟨(-733591 : ℚ) / 1152921504606846976, (733597 : ℚ) / 1152921504606846976⟩, ⟨(-144403 : ℚ) / 1152921504606846976, (72201 : ℚ) / 576460752303423488⟩], ![⟨(-110965667 : ℚ) / 576460752303423488, (221931335 : ℚ) / 1152921504606846976⟩, ⟨(-90034911 : ℚ) / 576460752303423488, (45017455 : ℚ) / 288230376151711744⟩, ⟨(-33101401 : ℚ) / 1152921504606846976, (4137675 : ℚ) / 144115188075855872⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state22, box22⟩

end ABCFlow.Leg2Tangent.Q2
