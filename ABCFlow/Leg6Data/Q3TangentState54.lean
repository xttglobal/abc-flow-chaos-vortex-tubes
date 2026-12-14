/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-204985729 : ℚ) / 288230376151711744, (819942841 : ℚ) / 1152921504606846976⟩, ⟨(-4295953 : ℚ) / 72057594037927936, (34367625 : ℚ) / 576460752303423488⟩, ⟨(-102603095 : ℚ) / 1152921504606846976, (51301543 : ℚ) / 576460752303423488⟩], ![⟨(-12411993051 : ℚ) / 576460752303423488, (24823986121 : ℚ) / 1152921504606846976⟩, ⟨(-2071110045 : ℚ) / 1152921504606846976, (1035555023 : ℚ) / 576460752303423488⟩, ⟨(-3148401101 : ℚ) / 1152921504606846976, (3148401105 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state54, box54⟩

end ABCFlow.Leg6Tangent.Q3
