/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-25528933 : ℚ) / 576460752303423488, (51057859 : ℚ) / 1152921504606846976⟩, ⟨(-21221679 : ℚ) / 576460752303423488, (10610837 : ℚ) / 288230376151711744⟩, ⟨(-14829761 : ℚ) / 576460752303423488, (14829759 : ℚ) / 576460752303423488⟩], ![⟨(-1306747833 : ℚ) / 1152921504606846976, (1306747837 : ℚ) / 1152921504606846976⟩, ⟨(-148202733 : ℚ) / 144115188075855872, (592810929 : ℚ) / 576460752303423488⟩, ⟨(-880041997 : ℚ) / 1152921504606846976, (880041997 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state34, box34⟩

end ABCFlow.Leg6Tangent.Q2
