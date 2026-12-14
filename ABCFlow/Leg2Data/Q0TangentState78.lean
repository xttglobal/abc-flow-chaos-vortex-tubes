/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-29976365419 : ℚ) / 576460752303423488, (29976365315 : ℚ) / 576460752303423488⟩, ⟨(-32751053327 : ℚ) / 1152921504606846976, (32751053319 : ℚ) / 1152921504606846976⟩, ⟨(-47527315913 : ℚ) / 1152921504606846976, (47527315919 : ℚ) / 1152921504606846976⟩], ![⟨(-67753238455 : ℚ) / 144115188075855872, (271012953889 : ℚ) / 576460752303423488⟩, ⟨(-275412033951 : ℚ) / 1152921504606846976, (275412033939 : ℚ) / 1152921504606846976⟩, ⟨(-199068218045 : ℚ) / 576460752303423488, (199068218051 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state78, box78⟩

end ABCFlow.Leg2Tangent.Q0
