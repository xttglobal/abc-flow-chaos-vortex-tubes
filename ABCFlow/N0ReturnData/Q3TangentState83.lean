/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-79713461749 : ℚ) / 576460752303423488, (159426923793 : ℚ) / 1152921504606846976⟩, ⟨(-64271604281 : ℚ) / 1152921504606846976, (1004243817 : ℚ) / 18014398509481984⟩, ⟨(-16587888421 : ℚ) / 288230376151711744, (33175776841 : ℚ) / 576460752303423488⟩], ![⟨(-162622945497 : ℚ) / 144115188075855872, (1300983563051 : ℚ) / 1152921504606846976⟩, ⟨(-499232314117 : ℚ) / 1152921504606846976, (124808078527 : ℚ) / 288230376151711744⟩, ⟨(-257378740149 : ℚ) / 576460752303423488, (128689370075 : ℚ) / 288230376151711744⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state83, box83⟩

end ABCFlow.N0ReturnTangent.Q3
