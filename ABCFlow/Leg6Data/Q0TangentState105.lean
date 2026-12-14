/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-71205004847 : ℚ) / 1152921504606846976, (35602502683 : ℚ) / 576460752303423488⟩, ⟨(-37120865595 : ℚ) / 1152921504606846976, (18560432993 : ℚ) / 576460752303423488⟩, ⟨(-267078919 : ℚ) / 1152921504606846976, (267078919 : ℚ) / 1152921504606846976⟩], ![⟨(-1166502719635 : ℚ) / 1152921504606846976, (1166502719531 : ℚ) / 1152921504606846976⟩, ⟨(-592116358093 : ℚ) / 1152921504606846976, (592116358089 : ℚ) / 1152921504606846976⟩, ⟨(-3610082391 : ℚ) / 1152921504606846976, (1805041195 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state105, box105⟩

end ABCFlow.Leg6Tangent.Q0
