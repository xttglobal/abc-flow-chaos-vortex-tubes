/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-23099 : ℚ) / 576460752303423488, (46199 : ℚ) / 1152921504606846976⟩, ⟨(-18129 : ℚ) / 576460752303423488, (9065 : ℚ) / 288230376151711744⟩, ⟨(-9761 : ℚ) / 288230376151711744, (9761 : ℚ) / 288230376151711744⟩], ![⟨(-5684075 : ℚ) / 576460752303423488, (11368149 : ℚ) / 1152921504606846976⟩, ⟨(-8974201 : ℚ) / 1152921504606846976, (8974199 : ℚ) / 1152921504606846976⟩, ⟨(-4837579 : ℚ) / 576460752303423488, (9675159 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state6, box6⟩

end ABCFlow.Leg2Tangent.Q3
