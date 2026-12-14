/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-4022083597 : ℚ) / 288230376151711744, (8044166907 : ℚ) / 576460752303423488⟩, ⟨(-25437352813 : ℚ) / 1152921504606846976, (12718676403 : ℚ) / 576460752303423488⟩, ⟨(-20006748287 : ℚ) / 1152921504606846976, (5001687073 : ℚ) / 288230376151711744⟩], ![⟨(-96277583531 : ℚ) / 576460752303423488, (192555166653 : ℚ) / 1152921504606846976⟩, ⟨(-215486512039 : ℚ) / 1152921504606846976, (107743256017 : ℚ) / 576460752303423488⟩, ⟨(-5261025689 : ℚ) / 36028797018963968, (84176411025 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state71, box71⟩

end ABCFlow.Leg2Tangent.Q1
