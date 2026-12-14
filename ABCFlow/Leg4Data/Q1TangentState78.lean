/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-13644896239 : ℚ) / 288230376151711744, (54579585939 : ℚ) / 1152921504606846976⟩, ⟨(-18549658421 : ℚ) / 576460752303423488, (4637414607 : ℚ) / 144115188075855872⟩, ⟨(-2940478327 : ℚ) / 72057594037927936, (47047653231 : ℚ) / 1152921504606846976⟩], ![⟨(-492375148709 : ℚ) / 1152921504606846976, (492375147461 : ℚ) / 1152921504606846976⟩, ⟨(-152172623007 : ℚ) / 576460752303423488, (152172623003 : ℚ) / 576460752303423488⟩, ⟨(-192033960719 : ℚ) / 576460752303423488, (384067921441 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state78, box78⟩

end ABCFlow.Leg4Tangent.Q1
