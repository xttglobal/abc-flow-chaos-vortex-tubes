/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-295012923 : ℚ) / 288230376151711744, (1180051637 : ℚ) / 1152921504606846976⟩, ⟨(-378876447 : ℚ) / 1152921504606846976, (189438223 : ℚ) / 576460752303423488⟩, ⟨(-4970707 : ℚ) / 18014398509481984, (318125247 : ℚ) / 1152921504606846976⟩], ![⟨(-35125216553 : ℚ) / 576460752303423488, (70250433371 : ℚ) / 1152921504606846976⟩, ⟨(-4904154751 : ℚ) / 1152921504606846976, (1226038689 : ℚ) / 288230376151711744⟩, ⟨(-3620417755 : ℚ) / 1152921504606846976, (3620417755 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state54, box54⟩

end ABCFlow.N0ReturnTangent.Q0
