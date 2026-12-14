/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-2985 : ℚ) / 144115188075855872, (23881 : ℚ) / 1152921504606846976⟩, ⟨(-21625 : ℚ) / 1152921504606846976, (21627 : ℚ) / 1152921504606846976⟩, ⟨(-19537 : ℚ) / 1152921504606846976, (1221 : ℚ) / 72057594037927936⟩], ![⟨(-2500181 : ℚ) / 576460752303423488, (5000365 : ℚ) / 1152921504606846976⟩, ⟨(-4542681 : ℚ) / 1152921504606846976, (2271341 : ℚ) / 576460752303423488⟩, ⟨(-4105373 : ℚ) / 1152921504606846976, (4105371 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state3, box3⟩

end ABCFlow.Leg8Tangent.Q3
