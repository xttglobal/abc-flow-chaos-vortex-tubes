/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-202232997599 : ℚ) / 576460752303423488, (404465993179 : ℚ) / 1152921504606846976⟩, ⟨(-33308122953 : ℚ) / 144115188075855872, (266464983631 : ℚ) / 1152921504606846976⟩, ⟨(-9267445755 : ℚ) / 72057594037927936, (74139566039 : ℚ) / 576460752303423488⟩], ![⟨(-3129512686305 : ℚ) / 1152921504606846976, (3129512687059 : ℚ) / 1152921504606846976⟩, ⟨(-1782210180305 : ℚ) / 1152921504606846976, (891105090151 : ℚ) / 576460752303423488⟩, ⟨(-58570460075 : ℚ) / 72057594037927936, (468563680599 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state106, box106⟩

end ABCFlow.N0ReturnTangent.Q2
