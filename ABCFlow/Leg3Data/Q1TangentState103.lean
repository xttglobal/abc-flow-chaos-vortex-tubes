/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-437877528175 : ℚ) / 1152921504606846976, (27367345629 : ℚ) / 72057594037927936⟩, ⟨(-163916700111 : ℚ) / 1152921504606846976, (81958350055 : ℚ) / 576460752303423488⟩, ⟨(-69260582021 : ℚ) / 1152921504606846976, (69260582025 : ℚ) / 1152921504606846976⟩], ![⟨(-249120867127 : ℚ) / 72057594037927936, (1992966937993 : ℚ) / 576460752303423488⟩, ⟨(-1286060930809 : ℚ) / 1152921504606846976, (321515232701 : ℚ) / 288230376151711744⟩, ⟨(-512383454387 : ℚ) / 1152921504606846976, (512383454387 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state103, box103⟩

end ABCFlow.Leg3Tangent.Q1
