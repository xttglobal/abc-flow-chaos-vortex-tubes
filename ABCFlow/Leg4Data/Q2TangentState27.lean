/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2061749 : ℚ) / 1152921504606846976, (2061751 : ℚ) / 1152921504606846976⟩, ⟨(-779079 : ℚ) / 576460752303423488, (1558155 : ℚ) / 1152921504606846976⟩, ⟨(-81125 : ℚ) / 288230376151711744, (324499 : ℚ) / 1152921504606846976⟩], ![⟨(-543923109 : ℚ) / 1152921504606846976, (271961557 : ℚ) / 576460752303423488⟩, ⟨(-202340945 : ℚ) / 576460752303423488, (202340943 : ℚ) / 576460752303423488⟩, ⟨(-17661869 : ℚ) / 288230376151711744, (35323737 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state27, box27⟩

end ABCFlow.Leg4Tangent.Q2
