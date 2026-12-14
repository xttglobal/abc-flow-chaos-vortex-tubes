/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-13204781901 : ℚ) / 1152921504606846976, (13204780181 : ℚ) / 1152921504606846976⟩, ⟨(-1879720911 : ℚ) / 144115188075855872, (7518883641 : ℚ) / 576460752303423488⟩, ⟨(-6842130393 : ℚ) / 576460752303423488, (13684260787 : ℚ) / 1152921504606846976⟩], ![⟨(-196417608835 : ℚ) / 1152921504606846976, (98208804731 : ℚ) / 576460752303423488⟩, ⟨(-119380294003 : ℚ) / 1152921504606846976, (119380294005 : ℚ) / 1152921504606846976⟩, ⟨(-108011828003 : ℚ) / 1152921504606846976, (54005914003 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state67, box67⟩

end ABCFlow.N0ReturnTangent.Q2
