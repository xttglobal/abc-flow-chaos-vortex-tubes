/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-2968095767 : ℚ) / 288230376151711744, (11872381749 : ℚ) / 1152921504606846976⟩, ⟨(-4269398763 : ℚ) / 288230376151711744, (17077595041 : ℚ) / 1152921504606846976⟩, ⟨(-14679190073 : ℚ) / 1152921504606846976, (7339595037 : ℚ) / 576460752303423488⟩], ![⟨(-181968394739 : ℚ) / 1152921504606846976, (181968394899 : ℚ) / 1152921504606846976⟩, ⟨(-77638929189 : ℚ) / 576460752303423488, (155277858371 : ℚ) / 1152921504606846976⟩, ⟨(-132587093645 : ℚ) / 1152921504606846976, (132587093645 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state69, box69⟩

end ABCFlow.Leg3Tangent.Q2
