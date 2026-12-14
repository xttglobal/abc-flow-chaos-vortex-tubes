/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1082172073 : ℚ) / 576460752303423488, (2164344265 : ℚ) / 1152921504606846976⟩, ⟨(-857826427 : ℚ) / 1152921504606846976, (107228303 : ℚ) / 144115188075855872⟩, ⟨(-697263245 : ℚ) / 1152921504606846976, (348631623 : ℚ) / 576460752303423488⟩], ![⟨(-49158477147 : ℚ) / 576460752303423488, (98316955107 : ℚ) / 1152921504606846976⟩, ⟨(-4483836547 : ℚ) / 576460752303423488, (4483836549 : ℚ) / 576460752303423488⟩, ⟨(-3407846889 : ℚ) / 576460752303423488, (6815693781 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state56, box56⟩

end ABCFlow.Leg8Tangent.Q1
