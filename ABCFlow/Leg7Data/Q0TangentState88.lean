/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-99827475827 : ℚ) / 288230376151711744, (199654950431 : ℚ) / 576460752303423488⟩, ⟨(-109971989029 : ℚ) / 1152921504606846976, (27492997257 : ℚ) / 288230376151711744⟩, ⟨(-35866147913 : ℚ) / 576460752303423488, (35866147911 : ℚ) / 576460752303423488⟩], ![⟨(-1584087890691 : ℚ) / 576460752303423488, (3168175781529 : ℚ) / 1152921504606846976⟩, ⟨(-837160509955 : ℚ) / 1152921504606846976, (209290127485 : ℚ) / 288230376151711744⟩, ⟨(-545501774909 : ℚ) / 1152921504606846976, (545501774921 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state88, box88⟩

end ABCFlow.Leg7Tangent.Q0
