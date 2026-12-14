/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-15946887483 : ℚ) / 36028797018963968, (255150199825 : ℚ) / 576460752303423488⟩, ⟨(-36294963161 : ℚ) / 144115188075855872, (72589926321 : ℚ) / 288230376151711744⟩, ⟨(-139849517959 : ℚ) / 1152921504606846976, (69924758981 : ℚ) / 576460752303423488⟩], ![⟨(-3697998224329 : ℚ) / 1152921504606846976, (924499556405 : ℚ) / 288230376151711744⟩, ⟨(-1815911983637 : ℚ) / 1152921504606846976, (907955991805 : ℚ) / 576460752303423488⟩, ⟨(-412912357361 : ℚ) / 576460752303423488, (412912357365 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state105, box105⟩

end ABCFlow.Leg8Tangent.Q1
