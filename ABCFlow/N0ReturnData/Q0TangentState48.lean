/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-138858997 : ℚ) / 576460752303423488, (277717973 : ℚ) / 1152921504606846976⟩, ⟨(-14662227 : ℚ) / 288230376151711744, (14662227 : ℚ) / 288230376151711744⟩, ⟨(-49157105 : ℚ) / 1152921504606846976, (12289277 : ℚ) / 288230376151711744⟩], ![⟨(-3192753537 : ℚ) / 144115188075855872, (25542028401 : ℚ) / 1152921504606846976⟩, ⟨(-1725767573 : ℚ) / 1152921504606846976, (431441895 : ℚ) / 288230376151711744⟩, ⟨(-953324831 : ℚ) / 1152921504606846976, (953324831 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state48, box48⟩

end ABCFlow.N0ReturnTangent.Q0
