/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-62621 : ℚ) / 576460752303423488, (62621 : ℚ) / 576460752303423488⟩, ⟨(-83375 : ℚ) / 576460752303423488, (166747 : ℚ) / 1152921504606846976⟩, ⟨(-30973 : ℚ) / 576460752303423488, (30973 : ℚ) / 576460752303423488⟩], ![⟨(-595991 : ℚ) / 576460752303423488, (1191977 : ℚ) / 1152921504606846976⟩, ⟨(-1585977 : ℚ) / 1152921504606846976, (792991 : ℚ) / 576460752303423488⟩, ⟨(-299275 : ℚ) / 576460752303423488, (299275 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state10, box10⟩

end ABCFlow.Leg6Tangent.Q1
