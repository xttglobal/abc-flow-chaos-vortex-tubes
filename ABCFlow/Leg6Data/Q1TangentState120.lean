/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-347503794697 : ℚ) / 576460752303423488, (695007594269 : ℚ) / 1152921504606846976⟩, ⟨(-27333179095 : ℚ) / 1152921504606846976, (6833294809 : ℚ) / 288230376151711744⟩, ⟨(-10532524515 : ℚ) / 1152921504606846976, (10532524515 : ℚ) / 1152921504606846976⟩], ![⟨(-5576116403697 : ℚ) / 576460752303423488, (11152232802577 : ℚ) / 1152921504606846976⟩, ⟨(-166278467613 : ℚ) / 576460752303423488, (332556935131 : ℚ) / 1152921504606846976⟩, ⟨(-70405271083 : ℚ) / 1152921504606846976, (35202635541 : ℚ) / 576460752303423488⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state120, box120⟩

end ABCFlow.Leg6Tangent.Q1
