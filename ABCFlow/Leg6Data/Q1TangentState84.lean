/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-4966219843 : ℚ) / 1152921504606846976, (1241554957 : ℚ) / 288230376151711744⟩, ⟨(-1925777681 : ℚ) / 576460752303423488, (3851555393 : ℚ) / 1152921504606846976⟩, ⟨(-727687009 : ℚ) / 576460752303423488, (1455374001 : ℚ) / 1152921504606846976⟩], ![⟨(-46975349693 : ℚ) / 576460752303423488, (46975349647 : ℚ) / 576460752303423488⟩, ⟨(-61488116865 : ℚ) / 1152921504606846976, (61488116849 : ℚ) / 1152921504606846976⟩, ⟨(-5814312657 : ℚ) / 288230376151711744, (5814312661 : ℚ) / 288230376151711744⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state84, box84⟩

end ABCFlow.Leg6Tangent.Q1
