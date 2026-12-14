/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-642223204035 : ℚ) / 1152921504606846976, (642223203775 : ℚ) / 1152921504606846976⟩, ⟨(-301754867485 : ℚ) / 576460752303423488, (603509734969 : ℚ) / 1152921504606846976⟩, ⟨(-21031648329 : ℚ) / 72057594037927936, (168253186637 : ℚ) / 576460752303423488⟩], ![⟨(-4679392477351 : ℚ) / 1152921504606846976, (2339696238769 : ℚ) / 576460752303423488⟩, ⟨(-522495246289 : ℚ) / 144115188075855872, (522495246289 : ℚ) / 144115188075855872⟩, ⟨(-2283738453891 : ℚ) / 1152921504606846976, (1141869226959 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state115, box115⟩

end ABCFlow.Leg2Tangent.Q0
