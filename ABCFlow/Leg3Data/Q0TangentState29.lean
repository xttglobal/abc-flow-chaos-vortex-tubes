/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3294919 : ℚ) / 1152921504606846976, (411865 : ℚ) / 144115188075855872⟩, ⟨(-2334745 : ℚ) / 1152921504606846976, (583683 : ℚ) / 288230376151711744⟩, ⟨(-271089 : ℚ) / 576460752303423488, (271089 : ℚ) / 576460752303423488⟩], ![⟨(-783944501 : ℚ) / 1152921504606846976, (783944517 : ℚ) / 1152921504606846976⟩, ⟨(-534576745 : ℚ) / 1152921504606846976, (66822095 : ℚ) / 144115188075855872⟩, ⟨(-24258147 : ℚ) / 288230376151711744, (24258147 : ℚ) / 288230376151711744⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state29, box29⟩

end ABCFlow.Leg3Tangent.Q0
