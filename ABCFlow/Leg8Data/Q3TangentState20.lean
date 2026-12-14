/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-739993 : ℚ) / 1152921504606846976, (184997 : ℚ) / 288230376151711744⟩, ⟨(-74925 : ℚ) / 144115188075855872, (149851 : ℚ) / 288230376151711744⟩, ⟨(-32777 : ℚ) / 288230376151711744, (131107 : ℚ) / 1152921504606846976⟩], ![⟨(-160613269 : ℚ) / 1152921504606846976, (40153317 : ℚ) / 288230376151711744⟩, ⟨(-65095105 : ℚ) / 576460752303423488, (130190213 : ℚ) / 1152921504606846976⟩, ⟨(-27349795 : ℚ) / 1152921504606846976, (27349793 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state20, box20⟩

end ABCFlow.Leg8Tangent.Q3
