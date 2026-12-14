/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-565603621357 : ℚ) / 1152921504606846976, (282801810689 : ℚ) / 576460752303423488⟩, ⟨(-135222978063 : ℚ) / 1152921504606846976, (135222978063 : ℚ) / 1152921504606846976⟩, ⟨(-31929252733 : ℚ) / 576460752303423488, (15964626367 : ℚ) / 288230376151711744⟩], ![⟨(-2431104885597 : ℚ) / 576460752303423488, (4862209768821 : ℚ) / 1152921504606846976⟩, ⟨(-1015528729615 : ℚ) / 1152921504606846976, (1015528729625 : ℚ) / 1152921504606846976⟩, ⟨(-453999924821 : ℚ) / 1152921504606846976, (453999924815 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state101, box101⟩

end ABCFlow.Leg2Tangent.Q3
