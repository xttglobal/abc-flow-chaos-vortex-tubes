/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-61293703 : ℚ) / 576460752303423488, (30646835 : ℚ) / 288230376151711744⟩, ⟨(-25170851 : ℚ) / 1152921504606846976, (12585421 : ℚ) / 576460752303423488⟩, ⟨(-9558709 : ℚ) / 576460752303423488, (4779355 : ℚ) / 288230376151711744⟩], ![⟨(-15287734115 : ℚ) / 1152921504606846976, (15287734351 : ℚ) / 1152921504606846976⟩, ⟨(-340131173 : ℚ) / 288230376151711744, (340131177 : ℚ) / 288230376151711744⟩, ⟨(-38576523 : ℚ) / 72057594037927936, (617224369 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state45, box45⟩

end ABCFlow.Leg3Tangent.Q0
