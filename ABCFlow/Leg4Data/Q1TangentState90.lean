/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-354848215175 : ℚ) / 1152921504606846976, (177424109071 : ℚ) / 576460752303423488⟩, ⟨(-80544293551 : ℚ) / 1152921504606846976, (80544293555 : ℚ) / 1152921504606846976⟩, ⟨(-51287184841 : ℚ) / 1152921504606846976, (6410898105 : ℚ) / 144115188075855872⟩], ![⟨(-759096084067 : ℚ) / 288230376151711744, (1518192166259 : ℚ) / 576460752303423488⟩, ⟨(-328148369853 : ℚ) / 576460752303423488, (164074184925 : ℚ) / 288230376151711744⟩, ⟨(-208652277249 : ℚ) / 576460752303423488, (417304554501 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state90, box90⟩

end ABCFlow.Leg4Tangent.Q1
