/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-643602119405 : ℚ) / 1152921504606846976, (643602120369 : ℚ) / 1152921504606846976⟩, ⟨(-78102274373 : ℚ) / 1152921504606846976, (39051137189 : ℚ) / 576460752303423488⟩, ⟨(-54666652711 : ℚ) / 1152921504606846976, (54666652711 : ℚ) / 1152921504606846976⟩], ![⟨(-2596258374381 : ℚ) / 576460752303423488, (2596258372859 : ℚ) / 576460752303423488⟩, ⟨(-149175393563 : ℚ) / 288230376151711744, (596701574247 : ℚ) / 1152921504606846976⟩, ⟨(-413307573489 : ℚ) / 1152921504606846976, (413307573489 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state94, box94⟩

end ABCFlow.N0ReturnTangent.Q3
