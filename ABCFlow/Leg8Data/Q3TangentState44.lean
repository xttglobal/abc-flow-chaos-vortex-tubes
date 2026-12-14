/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-61788163 : ℚ) / 576460752303423488, (123576373 : ℚ) / 1152921504606846976⟩, ⟨(-13418565 : ℚ) / 576460752303423488, (26837143 : ℚ) / 1152921504606846976⟩, ⟨(-9628779 : ℚ) / 576460752303423488, (19257559 : ℚ) / 1152921504606846976⟩], ![⟨(-3269239297 : ℚ) / 288230376151711744, (817309829 : ℚ) / 72057594037927936⟩, ⟨(-683718595 : ℚ) / 576460752303423488, (1367437197 : ℚ) / 1152921504606846976⟩, ⟨(-583292905 : ℚ) / 1152921504606846976, (291646453 : ℚ) / 576460752303423488⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state44, box44⟩

end ABCFlow.Leg8Tangent.Q3
