/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-149893208759 : ℚ) / 1152921504606846976, (149893207865 : ℚ) / 1152921504606846976⟩, ⟨(-59470077687 : ℚ) / 1152921504606846976, (59470077673 : ℚ) / 1152921504606846976⟩, ⟨(-70552114159 : ℚ) / 1152921504606846976, (35276057085 : ℚ) / 576460752303423488⟩], ![⟨(-1292135615545 : ℚ) / 1152921504606846976, (646067807553 : ℚ) / 576460752303423488⟩, ⟨(-484989044351 : ℚ) / 1152921504606846976, (121247261093 : ℚ) / 288230376151711744⟩, ⟨(-287302190647 : ℚ) / 576460752303423488, (287302190627 : ℚ) / 576460752303423488⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state84, box84⟩

end ABCFlow.Leg4Tangent.Q0
