/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State53
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-5729408485 : ℚ) / 576460752303423488, (11458816427 : ℚ) / 1152921504606846976⟩, ⟨(-706412099 : ℚ) / 288230376151711744, (2825648387 : ℚ) / 1152921504606846976⟩, ⟨(-2533082981 : ℚ) / 1152921504606846976, (633270745 : ℚ) / 288230376151711744⟩], ![⟨(-468876330867 : ℚ) / 576460752303423488, (468876330427 : ℚ) / 576460752303423488⟩, ⟨(-208815093 : ℚ) / 4503599627370496, (53456663805 : ℚ) / 1152921504606846976⟩, ⟨(-40212850319 : ℚ) / 1152921504606846976, (20106425159 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨M0QuadraticTrace.state53, box53⟩

end ABCFlow.M0QuadraticTangentTrace
