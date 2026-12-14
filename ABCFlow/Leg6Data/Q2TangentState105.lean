/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-35729309121 : ℚ) / 576460752303423488, (71458618913 : ℚ) / 1152921504606846976⟩, ⟨(-37408259565 : ℚ) / 1152921504606846976, (37408260031 : ℚ) / 1152921504606846976⟩, ⟨(-134036227 : ℚ) / 576460752303423488, (268072453 : ℚ) / 1152921504606846976⟩], ![⟨(-585309408135 : ℚ) / 576460752303423488, (585309408341 : ℚ) / 576460752303423488⟩, ⟨(-298390749047 : ℚ) / 576460752303423488, (149195374587 : ℚ) / 288230376151711744⟩, ⟨(-906683171 : ℚ) / 288230376151711744, (3626732683 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state105, box105⟩

end ABCFlow.Leg6Tangent.Q2
