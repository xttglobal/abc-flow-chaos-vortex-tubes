/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-1929435 : ℚ) / 1152921504606846976, (241179 : ℚ) / 144115188075855872⟩, ⟨(-1493965 : ℚ) / 1152921504606846976, (93373 : ℚ) / 72057594037927936⟩, ⟨(-297891 : ℚ) / 1152921504606846976, (148945 : ℚ) / 576460752303423488⟩], ![⟨(-227168127 : ℚ) / 576460752303423488, (454336245 : ℚ) / 1152921504606846976⟩, ⟨(-348736223 : ℚ) / 1152921504606846976, (348736215 : ℚ) / 1152921504606846976⟩, ⟨(-60205051 : ℚ) / 1152921504606846976, (60205051 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state26, box26⟩

end ABCFlow.Leg2Tangent.Q3
