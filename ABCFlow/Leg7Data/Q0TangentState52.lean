/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-375407317 : ℚ) / 576460752303423488, (375406845 : ℚ) / 576460752303423488⟩, ⟨(-187719693 : ℚ) / 1152921504606846976, (187719669 : ℚ) / 1152921504606846976⟩, ⟨(-82390721 : ℚ) / 576460752303423488, (164781443 : ℚ) / 1152921504606846976⟩], ![⟨(-53446241715 : ℚ) / 1152921504606846976, (26723120877 : ℚ) / 576460752303423488⟩, ⟨(-3400928887 : ℚ) / 1152921504606846976, (1700464445 : ℚ) / 576460752303423488⟩, ⟨(-288761983 : ℚ) / 144115188075855872, (2310095865 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state52, box52⟩

end ABCFlow.Leg7Tangent.Q0
