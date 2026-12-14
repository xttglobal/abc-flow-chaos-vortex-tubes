/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-645264360807 : ℚ) / 1152921504606846976, (645264358553 : ℚ) / 1152921504606846976⟩, ⟨(-83916155339 : ℚ) / 1152921504606846976, (20979038833 : ℚ) / 288230376151711744⟩, ⟨(-58539309177 : ℚ) / 1152921504606846976, (58539309181 : ℚ) / 1152921504606846976⟩], ![⟨(-5589754778267 : ℚ) / 1152921504606846976, (2794877388347 : ℚ) / 576460752303423488⟩, ⟨(-656494642339 : ℚ) / 1152921504606846976, (328247321165 : ℚ) / 576460752303423488⟩, ⟨(-221482682623 : ℚ) / 576460752303423488, (865166729 : ℚ) / 2251799813685248⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state98, box98⟩

end ABCFlow.Leg2Tangent.Q1
