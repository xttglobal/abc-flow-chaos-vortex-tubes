/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-431703751195 : ℚ) / 1152921504606846976, (431703751349 : ℚ) / 1152921504606846976⟩, ⟨(-312761664673 : ℚ) / 1152921504606846976, (312761664667 : ℚ) / 1152921504606846976⟩, ⟨(-12783283637 : ℚ) / 72057594037927936, (51133134549 : ℚ) / 288230376151711744⟩], ![⟨(-3087929149509 : ℚ) / 1152921504606846976, (3087929150525 : ℚ) / 1152921504606846976⟩, ⟨(-1945330120483 : ℚ) / 1152921504606846976, (1945330120453 : ℚ) / 1152921504606846976⟩, ⟨(-1202182196517 : ℚ) / 1152921504606846976, (75136387283 : ℚ) / 72057594037927936⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state107, box107⟩

end ABCFlow.Leg8Tangent.Q1
