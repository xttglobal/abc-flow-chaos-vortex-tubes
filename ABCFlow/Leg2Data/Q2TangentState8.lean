/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-32935 : ℚ) / 576460752303423488, (65867 : ℚ) / 1152921504606846976⟩, ⟨(-65687 : ℚ) / 1152921504606846976, (65687 : ℚ) / 1152921504606846976⟩, ⟨(-47301 : ℚ) / 1152921504606846976, (23651 : ℚ) / 576460752303423488⟩], ![⟨(-2050183 : ℚ) / 144115188075855872, (2050183 : ℚ) / 144115188075855872⟩, ⟨(-4111193 : ℚ) / 288230376151711744, (8222385 : ℚ) / 576460752303423488⟩, ⟨(-11865715 : ℚ) / 1152921504606846976, (2966429 : ℚ) / 288230376151711744⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state8, box8⟩

end ABCFlow.Leg2Tangent.Q2
