/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-568103 : ℚ) / 576460752303423488, (1136207 : ℚ) / 1152921504606846976⟩, ⟨(-113843 : ℚ) / 144115188075855872, (455359 : ℚ) / 576460752303423488⟩, ⟨(-173685 : ℚ) / 1152921504606846976, (43421 : ℚ) / 288230376151711744⟩], ![⟨(-313042715 : ℚ) / 1152921504606846976, (313042725 : ℚ) / 1152921504606846976⟩, ⟨(-125298385 : ℚ) / 576460752303423488, (250596775 : ℚ) / 1152921504606846976⟩, ⟨(-681099 : ℚ) / 18014398509481984, (43590337 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state24, box24⟩

end ABCFlow.Leg4Tangent.Q3
