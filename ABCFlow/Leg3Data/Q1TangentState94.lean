/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-255626198843 : ℚ) / 576460752303423488, (255626200049 : ℚ) / 576460752303423488⟩, ⟨(-62723189183 : ℚ) / 1152921504606846976, (62723189179 : ℚ) / 1152921504606846976⟩, ⟨(-43275216035 : ℚ) / 1152921504606846976, (5409402005 : ℚ) / 144115188075855872⟩], ![⟨(-4769779221029 : ℚ) / 1152921504606846976, (4769779223521 : ℚ) / 1152921504606846976⟩, ⟨(-276259609103 : ℚ) / 576460752303423488, (552519218207 : ℚ) / 1152921504606846976⟩, ⟨(-377297574067 : ℚ) / 1152921504606846976, (377297574067 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state94, box94⟩

end ABCFlow.Leg3Tangent.Q1
