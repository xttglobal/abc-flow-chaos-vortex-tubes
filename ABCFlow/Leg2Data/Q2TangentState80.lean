/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-82192448995 : ℚ) / 1152921504606846976, (41096224833 : ℚ) / 576460752303423488⟩, ⟨(-18322206065 : ℚ) / 576460752303423488, (36644412125 : ℚ) / 1152921504606846976⟩, ⟨(-56669373857 : ℚ) / 1152921504606846976, (56669373869 : ℚ) / 1152921504606846976⟩], ![⟨(-733633304173 : ℚ) / 1152921504606846976, (733633304141 : ℚ) / 1152921504606846976⟩, ⟨(-308388605843 : ℚ) / 1152921504606846976, (308388605847 : ℚ) / 1152921504606846976⟩, ⟨(-59468422251 : ℚ) / 144115188075855872, (475747377997 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state80, box80⟩

end ABCFlow.Leg2Tangent.Q2
