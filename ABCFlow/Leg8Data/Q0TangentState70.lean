/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-18116758829 : ℚ) / 1152921504606846976, (9058379237 : ℚ) / 576460752303423488⟩, ⟨(-28415606233 : ℚ) / 1152921504606846976, (28415606229 : ℚ) / 1152921504606846976⟩, ⟨(-23217144859 : ℚ) / 1152921504606846976, (23217144857 : ℚ) / 1152921504606846976⟩], ![⟨(-198466497865 : ℚ) / 1152921504606846976, (198466499899 : ℚ) / 1152921504606846976⟩, ⟨(-207560064797 : ℚ) / 1152921504606846976, (207560064809 : ℚ) / 1152921504606846976⟩, ⟨(-84246224685 : ℚ) / 576460752303423488, (84246224685 : ℚ) / 576460752303423488⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state70, box70⟩

end ABCFlow.Leg8Tangent.Q0
