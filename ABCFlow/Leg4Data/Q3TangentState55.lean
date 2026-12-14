/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-588974533 : ℚ) / 576460752303423488, (1177947445 : ℚ) / 1152921504606846976⟩, ⟨(-5857909 : ℚ) / 18014398509481984, (23431635 : ℚ) / 72057594037927936⟩, ⟨(-320673569 : ℚ) / 1152921504606846976, (160336785 : ℚ) / 576460752303423488⟩], ![⟨(-41202361955 : ℚ) / 576460752303423488, (82404724975 : ℚ) / 1152921504606846976⟩, ⟨(-2604493009 : ℚ) / 576460752303423488, (1302246505 : ℚ) / 288230376151711744⟩, ⟨(-3966241335 : ℚ) / 1152921504606846976, (1983120667 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state55, box55⟩

end ABCFlow.Leg4Tangent.Q3
