/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-297134987 : ℚ) / 1152921504606846976, (148567595 : ℚ) / 576460752303423488⟩, ⟨(-31821721 : ℚ) / 576460752303423488, (31821723 : ℚ) / 576460752303423488⟩, ⟨(-6798287 : ℚ) / 144115188075855872, (54386295 : ℚ) / 1152921504606846976⟩], ![⟨(-30087579657 : ℚ) / 1152921504606846976, (15043789585 : ℚ) / 576460752303423488⟩, ⟨(-1861260821 : ℚ) / 1152921504606846976, (930630401 : ℚ) / 576460752303423488⟩, ⟨(-1082777075 : ℚ) / 1152921504606846976, (1082777075 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state49, box49⟩

end ABCFlow.Leg3Tangent.Q3
