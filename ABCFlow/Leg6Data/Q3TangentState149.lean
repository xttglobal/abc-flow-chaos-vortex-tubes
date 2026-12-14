/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State149
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box149 : Fin 2 → JetChecker.Box := ![![⟨(-2056955731137 : ℚ) / 1152921504606846976, (128559733065 : ℚ) / 72057594037927936⟩, ⟨(-284282690203 : ℚ) / 1152921504606846976, (284282690207 : ℚ) / 1152921504606846976⟩, ⟨(-137922572405 : ℚ) / 1152921504606846976, (137922572411 : ℚ) / 1152921504606846976⟩], ![⟨(-10764501293487 : ℚ) / 576460752303423488, (10764501293255 : ℚ) / 576460752303423488⟩, ⟨(-922912599715 : ℚ) / 576460752303423488, (461456299853 : ℚ) / 288230376151711744⟩, ⟨(-429249434615 : ℚ) / 576460752303423488, (214624717307 : ℚ) / 288230376151711744⟩]]

def state149 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state149, box149⟩

end ABCFlow.Leg6Tangent.Q3
