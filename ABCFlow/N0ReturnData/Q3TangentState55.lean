/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1533416839 : ℚ) / 1152921504606846976, (1533417155 : ℚ) / 1152921504606846976⟩, ⟨(-272950813 : ℚ) / 576460752303423488, (272950817 : ℚ) / 576460752303423488⟩, ⟨(-442843041 : ℚ) / 1152921504606846976, (13838845 : ℚ) / 36028797018963968⟩], ![⟨(-82894445303 : ℚ) / 1152921504606846976, (20723611065 : ℚ) / 288230376151711744⟩, ⟨(-6499207417 : ℚ) / 1152921504606846976, (6499207407 : ℚ) / 1152921504606846976⟩, ⟨(-1199547721 : ℚ) / 288230376151711744, (4798190885 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state55, box55⟩

end ABCFlow.N0ReturnTangent.Q3
