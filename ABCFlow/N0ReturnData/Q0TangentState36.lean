/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-19565647 : ℚ) / 1152921504606846976, (4891411 : ℚ) / 288230376151711744⟩, ⟨(-7591539 : ℚ) / 1152921504606846976, (3795769 : ℚ) / 576460752303423488⟩, ⟨(-754991 : ℚ) / 288230376151711744, (3019965 : ℚ) / 1152921504606846976⟩], ![⟨(-3149665385 : ℚ) / 1152921504606846976, (393708175 : ℚ) / 144115188075855872⟩, ⟨(-983994601 : ℚ) / 1152921504606846976, (983994607 : ℚ) / 1152921504606846976⟩, ⟨(-123747951 : ℚ) / 576460752303423488, (247495901 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state36, box36⟩

end ABCFlow.N0ReturnTangent.Q0
