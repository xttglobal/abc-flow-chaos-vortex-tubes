/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-24210555 : ℚ) / 576460752303423488, (12105233 : ℚ) / 288230376151711744⟩, ⟨(-6091323 : ℚ) / 576460752303423488, (6091307 : ℚ) / 576460752303423488⟩, ⟨(-7141435 : ℚ) / 1152921504606846976, (1785359 : ℚ) / 288230376151711744⟩], ![⟨(-7710277685 : ℚ) / 1152921504606846976, (7710277801 : ℚ) / 1152921504606846976⟩, ⟨(-1185025633 : ℚ) / 1152921504606846976, (148128205 : ℚ) / 144115188075855872⟩, ⟨(-50483035 : ℚ) / 144115188075855872, (403864279 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state41, box41⟩

end ABCFlow.Leg4Tangent.Q3
