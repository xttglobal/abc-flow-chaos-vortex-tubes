/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-180956966207 : ℚ) / 576460752303423488, (45239241739 : ℚ) / 144115188075855872⟩, ⟨(-99673036137 : ℚ) / 576460752303423488, (99673036137 : ℚ) / 576460752303423488⟩, ⟨(-95061753457 : ℚ) / 1152921504606846976, (95061753461 : ℚ) / 1152921504606846976⟩], ![⟨(-816156420459 : ℚ) / 288230376151711744, (3264625683385 : ℚ) / 1152921504606846976⟩, ⟨(-772482430801 : ℚ) / 576460752303423488, (386241215399 : ℚ) / 288230376151711744⟩, ⟨(-347640430161 : ℚ) / 576460752303423488, (173820215081 : ℚ) / 288230376151711744⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state105, box105⟩

end ABCFlow.Leg3Tangent.Q1
