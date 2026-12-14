/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-553733 : ℚ) / 1152921504606846976, (553737 : ℚ) / 1152921504606846976⟩, ⟨(-221999 : ℚ) / 576460752303423488, (222001 : ℚ) / 576460752303423488⟩, ⟨(-105735 : ℚ) / 1152921504606846976, (52867 : ℚ) / 576460752303423488⟩], ![⟨(-138233967 : ℚ) / 1152921504606846976, (138233969 : ℚ) / 1152921504606846976⟩, ⟨(-110891163 : ℚ) / 1152921504606846976, (110891161 : ℚ) / 1152921504606846976⟩, ⟨(-6413427 : ℚ) / 288230376151711744, (6413427 : ℚ) / 288230376151711744⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state19, box19⟩

end ABCFlow.Leg2Tangent.Q2
