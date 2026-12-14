/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-352187 : ℚ) / 1152921504606846976, (44023 : ℚ) / 144115188075855872⟩, ⟨(-126827 : ℚ) / 576460752303423488, (31707 : ℚ) / 144115188075855872⟩, ⟨(-45701 : ℚ) / 576460752303423488, (91403 : ℚ) / 1152921504606846976⟩], ![⟨(-95379731 : ℚ) / 1152921504606846976, (95379733 : ℚ) / 1152921504606846976⟩, ⟨(-17196765 : ℚ) / 288230376151711744, (68787055 : ℚ) / 1152921504606846976⟩, ⟨(-24704337 : ℚ) / 1152921504606846976, (24704335 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state16, box16⟩

end ABCFlow.Leg3Tangent.Q3
