/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-3557955221 : ℚ) / 144115188075855872, (28463641765 : ℚ) / 1152921504606846976⟩, ⟨(-32343742039 : ℚ) / 1152921504606846976, (16171871021 : ℚ) / 576460752303423488⟩, ⟨(-6824644723 : ℚ) / 288230376151711744, (27298578895 : ℚ) / 1152921504606846976⟩], ![⟨(-283014201909 : ℚ) / 1152921504606846976, (70753550343 : ℚ) / 288230376151711744⟩, ⟨(-136942972053 : ℚ) / 576460752303423488, (273885944103 : ℚ) / 1152921504606846976⟩, ⟨(-229754579671 : ℚ) / 1152921504606846976, (229754579665 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state74, box74⟩

end ABCFlow.Leg2Tangent.Q3
