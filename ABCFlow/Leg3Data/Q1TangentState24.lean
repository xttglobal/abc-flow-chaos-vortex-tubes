/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1211283 : ℚ) / 1152921504606846976, (1211301 : ℚ) / 1152921504606846976⟩, ⟨(-121273 : ℚ) / 144115188075855872, (485091 : ℚ) / 576460752303423488⟩, ⟨(-184719 : ℚ) / 1152921504606846976, (184719 : ℚ) / 1152921504606846976⟩], ![⟨(-157183539 : ℚ) / 576460752303423488, (78591771 : ℚ) / 288230376151711744⟩, ⟨(-125733427 : ℚ) / 576460752303423488, (251466859 : ℚ) / 1152921504606846976⟩, ⟨(-21831443 : ℚ) / 576460752303423488, (21831443 : ℚ) / 576460752303423488⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state24, box24⟩

end ABCFlow.Leg3Tangent.Q1
