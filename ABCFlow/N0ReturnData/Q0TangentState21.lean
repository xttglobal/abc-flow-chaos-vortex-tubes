/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-819719 : ℚ) / 1152921504606846976, (102465 : ℚ) / 144115188075855872⟩, ⟨(-665531 : ℚ) / 1152921504606846976, (665529 : ℚ) / 1152921504606846976⟩, ⟨(-136815 : ℚ) / 1152921504606846976, (68407 : ℚ) / 576460752303423488⟩], ![⟨(-188238755 : ℚ) / 1152921504606846976, (188238759 : ℚ) / 1152921504606846976⟩, ⟨(-76502943 : ℚ) / 576460752303423488, (153005885 : ℚ) / 1152921504606846976⟩, ⟨(-7441969 : ℚ) / 288230376151711744, (7441969 : ℚ) / 288230376151711744⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state21, box21⟩

end ABCFlow.N0ReturnTangent.Q0
