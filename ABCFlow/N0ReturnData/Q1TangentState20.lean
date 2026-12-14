/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-695285 : ℚ) / 1152921504606846976, (695287 : ℚ) / 1152921504606846976⟩, ⟨(-70483 : ℚ) / 144115188075855872, (563869 : ℚ) / 1152921504606846976⟩, ⟨(-123149 : ℚ) / 1152921504606846976, (123151 : ℚ) / 1152921504606846976⟩], ![⟨(-160633633 : ℚ) / 1152921504606846976, (160633633 : ℚ) / 1152921504606846976⟩, ⟨(-130365877 : ℚ) / 1152921504606846976, (130365879 : ℚ) / 1152921504606846976⟩, ⟨(-27319267 : ℚ) / 1152921504606846976, (6829817 : ℚ) / 288230376151711744⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state20, box20⟩

end ABCFlow.N0ReturnTangent.Q1
