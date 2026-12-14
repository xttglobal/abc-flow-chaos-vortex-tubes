/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-36567643587 : ℚ) / 1152921504606846976, (36567643343 : ℚ) / 1152921504606846976⟩, ⟨(-24862284311 : ℚ) / 576460752303423488, (49724568625 : ℚ) / 1152921504606846976⟩, ⟨(-18935038075 : ℚ) / 576460752303423488, (9467519037 : ℚ) / 288230376151711744⟩], ![⟨(-341070469257 : ℚ) / 1152921504606846976, (341070470127 : ℚ) / 1152921504606846976⟩, ⟨(-383395348789 : ℚ) / 1152921504606846976, (383395348799 : ℚ) / 1152921504606846976⟩, ⟨(-290205198439 : ℚ) / 1152921504606846976, (145102599223 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state74, box74⟩

end ABCFlow.Leg7Tangent.Q3
