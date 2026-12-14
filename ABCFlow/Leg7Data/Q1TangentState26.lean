/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-2096285 : ℚ) / 1152921504606846976, (1048131 : ℚ) / 576460752303423488⟩, ⟨(-823649 : ℚ) / 576460752303423488, (1647271 : ℚ) / 1152921504606846976⟩, ⟨(-336975 : ℚ) / 1152921504606846976, (336975 : ℚ) / 1152921504606846976⟩], ![⟨(-225605145 : ℚ) / 576460752303423488, (112802573 : ℚ) / 288230376151711744⟩, ⟨(-352546245 : ℚ) / 1152921504606846976, (352546245 : ℚ) / 1152921504606846976⟩, ⟨(-32162243 : ℚ) / 576460752303423488, (64324485 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state26, box26⟩

end ABCFlow.Leg7Tangent.Q1
