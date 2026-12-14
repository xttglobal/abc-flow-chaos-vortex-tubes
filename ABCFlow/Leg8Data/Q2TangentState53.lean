/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-494143591 : ℚ) / 576460752303423488, (494143265 : ℚ) / 576460752303423488⟩, ⟨(-18014707 : ℚ) / 72057594037927936, (144117651 : ℚ) / 576460752303423488⟩, ⟨(-248736731 : ℚ) / 1152921504606846976, (248736731 : ℚ) / 1152921504606846976⟩], ![⟨(-30074567463 : ℚ) / 576460752303423488, (60149134717 : ℚ) / 1152921504606846976⟩, ⟨(-3929604223 : ℚ) / 1152921504606846976, (3929604213 : ℚ) / 1152921504606846976⟩, ⟨(-1428630757 : ℚ) / 576460752303423488, (2857261517 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state53, box53⟩

end ABCFlow.Leg8Tangent.Q2
