/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-64317 : ℚ) / 1152921504606846976, (64319 : ℚ) / 1152921504606846976⟩, ⟨(-64617 : ℚ) / 1152921504606846976, (32309 : ℚ) / 576460752303423488⟩, ⟨(-36315 : ℚ) / 1152921504606846976, (36315 : ℚ) / 1152921504606846976⟩], ![⟨(-602993 : ℚ) / 1152921504606846976, (602993 : ℚ) / 1152921504606846976⟩, ⟨(-303165 : ℚ) / 576460752303423488, (75791 : ℚ) / 144115188075855872⟩, ⟨(-346933 : ℚ) / 1152921504606846976, (173465 : ℚ) / 576460752303423488⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state7, box7⟩

end ABCFlow.Leg6Tangent.Q0
