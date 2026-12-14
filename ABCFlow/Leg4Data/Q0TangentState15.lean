/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-289799 : ℚ) / 1152921504606846976, (144901 : ℚ) / 576460752303423488⟩, ⟨(-25379 : ℚ) / 144115188075855872, (203027 : ℚ) / 1152921504606846976⟩, ⟨(-86707 : ℚ) / 1152921504606846976, (86703 : ℚ) / 1152921504606846976⟩], ![⟨(-2607979 : ℚ) / 36028797018963968, (20863833 : ℚ) / 288230376151711744⟩, ⟨(-29291115 : ℚ) / 576460752303423488, (14645557 : ℚ) / 288230376151711744⟩, ⟨(-25022603 : ℚ) / 1152921504606846976, (12511301 : ℚ) / 576460752303423488⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state15, box15⟩

end ABCFlow.Leg4Tangent.Q0
