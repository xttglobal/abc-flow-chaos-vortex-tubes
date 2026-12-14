/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-3798187805 : ℚ) / 1152921504606846976, (949546807 : ℚ) / 288230376151711744⟩, ⟨(-926322799 : ℚ) / 576460752303423488, (1852645593 : ℚ) / 1152921504606846976⟩, ⟨(-1747649375 : ℚ) / 1152921504606846976, (54614043 : ℚ) / 36028797018963968⟩], ![⟨(-36463569535 : ℚ) / 288230376151711744, (145854278557 : ℚ) / 1152921504606846976⟩, ⟨(-9767735897 : ℚ) / 576460752303423488, (19535471789 : ℚ) / 1152921504606846976⟩, ⟨(-8999840695 : ℚ) / 576460752303423488, (8999840695 : ℚ) / 576460752303423488⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state59, box59⟩

end ABCFlow.Leg2Tangent.Q0
