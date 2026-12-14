/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-165117 : ℚ) / 576460752303423488, (330235 : ℚ) / 1152921504606846976⟩, ⟨(-237865 : ℚ) / 1152921504606846976, (29733 : ℚ) / 144115188075855872⟩, ⟨(-85647 : ℚ) / 1152921504606846976, (42823 : ℚ) / 576460752303423488⟩], ![⟨(-11871901 : ℚ) / 144115188075855872, (23743803 : ℚ) / 288230376151711744⟩, ⟨(-34247037 : ℚ) / 576460752303423488, (68494075 : ℚ) / 1152921504606846976⟩, ⟨(-12287383 : ℚ) / 576460752303423488, (24574765 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state16, box16⟩

end ABCFlow.Leg4Tangent.Q2
