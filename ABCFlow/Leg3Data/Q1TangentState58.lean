/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-2736171043 : ℚ) / 1152921504606846976, (2736172279 : ℚ) / 1152921504606846976⟩, ⟨(-621255789 : ℚ) / 576460752303423488, (1242511577 : ℚ) / 1152921504606846976⟩, ⟨(-1074130303 : ℚ) / 1152921504606846976, (8391643 : ℚ) / 9007199254740992⟩], ![⟨(-128307018885 : ℚ) / 1152921504606846976, (128307020153 : ℚ) / 1152921504606846976⟩, ⟨(-1801334267 : ℚ) / 144115188075855872, (14410674139 : ℚ) / 1152921504606846976⟩, ⟨(-3010940805 : ℚ) / 288230376151711744, (12043763217 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state58, box58⟩

end ABCFlow.Leg3Tangent.Q1
