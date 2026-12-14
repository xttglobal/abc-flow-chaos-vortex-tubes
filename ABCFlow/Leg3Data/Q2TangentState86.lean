/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-196595099993 : ℚ) / 1152921504606846976, (98297549225 : ℚ) / 576460752303423488⟩, ⟨(-7692933925 : ℚ) / 144115188075855872, (61543471393 : ℚ) / 1152921504606846976⟩, ⟨(-22812228377 : ℚ) / 576460752303423488, (11406114189 : ℚ) / 288230376151711744⟩], ![⟨(-924574177727 : ℚ) / 576460752303423488, (924574177809 : ℚ) / 576460752303423488⟩, ⟨(-550915679045 : ℚ) / 1152921504606846976, (137728919759 : ℚ) / 288230376151711744⟩, ⟨(-407986474337 : ℚ) / 1152921504606846976, (407986474341 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state86, box86⟩

end ABCFlow.Leg3Tangent.Q2
