/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-381907490251 : ℚ) / 576460752303423488, (381907493149 : ℚ) / 576460752303423488⟩, ⟨(-105743697443 : ℚ) / 1152921504606846976, (13217962181 : ℚ) / 144115188075855872⟩, ⟨(-36142599335 : ℚ) / 576460752303423488, (72285198673 : ℚ) / 1152921504606846976⟩], ![⟨(-6431240603615 : ℚ) / 1152921504606846976, (6431240596295 : ℚ) / 1152921504606846976⟩, ⟨(-787167506577 : ℚ) / 1152921504606846976, (787167506573 : ℚ) / 1152921504606846976⟩, ⟨(-515117154677 : ℚ) / 1152921504606846976, (515117154679 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state101, box101⟩

end ABCFlow.Leg4Tangent.Q1
