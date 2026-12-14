/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-394037 : ℚ) / 1152921504606846976, (197017 : ℚ) / 576460752303423488⟩, ⟨(-297647 : ℚ) / 1152921504606846976, (297649 : ℚ) / 1152921504606846976⟩, ⟨(-91381 : ℚ) / 1152921504606846976, (45691 : ℚ) / 576460752303423488⟩], ![⟨(-106469463 : ℚ) / 1152921504606846976, (106469465 : ℚ) / 1152921504606846976⟩, ⟨(-40243541 : ℚ) / 576460752303423488, (80487075 : ℚ) / 1152921504606846976⟩, ⟨(-24476189 : ℚ) / 1152921504606846976, (24476187 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state17, box17⟩

end ABCFlow.Leg3Tangent.Q3
