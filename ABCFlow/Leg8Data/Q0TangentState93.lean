/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-165842705619 : ℚ) / 288230376151711744, (663370821415 : ℚ) / 1152921504606846976⟩, ⟨(-90287678845 : ℚ) / 1152921504606846976, (45143839425 : ℚ) / 576460752303423488⟩, ⟨(-28586988669 : ℚ) / 576460752303423488, (14293494333 : ℚ) / 288230376151711744⟩], ![⟨(-4975726501007 : ℚ) / 1152921504606846976, (2487863253389 : ℚ) / 576460752303423488⟩, ⟨(-645203414785 : ℚ) / 1152921504606846976, (322601707393 : ℚ) / 576460752303423488⟩, ⟨(-405384744259 : ℚ) / 1152921504606846976, (405384744261 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state93, box93⟩

end ABCFlow.Leg8Tangent.Q0
