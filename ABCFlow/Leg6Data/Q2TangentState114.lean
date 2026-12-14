/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-322923980611 : ℚ) / 1152921504606846976, (322923983803 : ℚ) / 1152921504606846976⟩, ⟨(-25456655569 : ℚ) / 1152921504606846976, (6364163967 : ℚ) / 288230376151711744⟩, ⟨(-367644283 : ℚ) / 288230376151711744, (367644283 : ℚ) / 288230376151711744⟩], ![⟨(-5239468818139 : ℚ) / 1152921504606846976, (1309867205011 : ℚ) / 288230376151711744⟩, ⟨(-196602091773 : ℚ) / 576460752303423488, (196602091855 : ℚ) / 576460752303423488⟩, ⟨(-2898432843 : ℚ) / 288230376151711744, (5796865687 : ℚ) / 576460752303423488⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state114, box114⟩

end ABCFlow.Leg6Tangent.Q2
