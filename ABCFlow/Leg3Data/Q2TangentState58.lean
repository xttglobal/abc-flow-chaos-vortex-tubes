/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-2739240503 : ℚ) / 1152921504606846976, (684809677 : ℚ) / 288230376151711744⟩, ⟨(-1243942501 : ℚ) / 1152921504606846976, (621971247 : ℚ) / 576460752303423488⟩, ⟨(-134382219 : ℚ) / 144115188075855872, (1075057753 : ℚ) / 1152921504606846976⟩], ![⟨(-128457089405 : ℚ) / 1152921504606846976, (16057136203 : ℚ) / 144115188075855872⟩, ⟨(-7221196763 : ℚ) / 576460752303423488, (7221196761 : ℚ) / 576460752303423488⟩, ⟨(-6033275401 : ℚ) / 576460752303423488, (6033275401 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state58, box58⟩

end ABCFlow.Leg3Tangent.Q2
