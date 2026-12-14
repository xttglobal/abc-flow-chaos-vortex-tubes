/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-237077275 : ℚ) / 576460752303423488, (474154141 : ℚ) / 1152921504606846976⟩, ⟨(-109773571 : ℚ) / 1152921504606846976, (109773561 : ℚ) / 1152921504606846976⟩, ⟨(-95453097 : ℚ) / 1152921504606846976, (11931637 : ℚ) / 144115188075855872⟩], ![⟨(-36175467029 : ℚ) / 1152921504606846976, (18087733449 : ℚ) / 576460752303423488⟩, ⟨(-1120009187 : ℚ) / 576460752303423488, (1120009181 : ℚ) / 576460752303423488⟩, ⟨(-704951533 : ℚ) / 576460752303423488, (1409903067 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state50, box50⟩

end ABCFlow.Leg8Tangent.Q2
