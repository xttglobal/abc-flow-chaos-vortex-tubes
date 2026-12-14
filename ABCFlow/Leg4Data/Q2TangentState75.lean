/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-29990417615 : ℚ) / 1152921504606846976, (29990417663 : ℚ) / 1152921504606846976⟩, ⟨(-36577218829 : ℚ) / 1152921504606846976, (36577218829 : ℚ) / 1152921504606846976⟩, ⟨(-30116676475 : ℚ) / 1152921504606846976, (15058338239 : ℚ) / 576460752303423488⟩], ![⟨(-298290253035 : ℚ) / 1152921504606846976, (74572563289 : ℚ) / 288230376151711744⟩, ⟨(-75287755541 : ℚ) / 288230376151711744, (301151022171 : ℚ) / 1152921504606846976⟩, ⟨(-246419789831 : ℚ) / 1152921504606846976, (246419789827 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state75, box75⟩

end ABCFlow.Leg4Tangent.Q2
