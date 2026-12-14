/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-311153 : ℚ) / 1152921504606846976, (155577 : ℚ) / 576460752303423488⟩, ⟨(-107191 : ℚ) / 576460752303423488, (53595 : ℚ) / 288230376151711744⟩, ⟨(-54295 : ℚ) / 576460752303423488, (27147 : ℚ) / 288230376151711744⟩], ![⟨(-35486431 : ℚ) / 576460752303423488, (70972863 : ℚ) / 1152921504606846976⟩, ⟨(-49011063 : ℚ) / 1152921504606846976, (24505533 : ℚ) / 576460752303423488⟩, ⟨(-24875007 : ℚ) / 1152921504606846976, (24875009 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state14, box14⟩

end ABCFlow.Leg7Tangent.Q3
