/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-295468507 : ℚ) / 288230376151711744, (1181874301 : ℚ) / 1152921504606846976⟩, ⟨(-379099829 : ℚ) / 1152921504606846976, (189549919 : ℚ) / 576460752303423488⟩, ⟨(-318630423 : ℚ) / 1152921504606846976, (318630421 : ℚ) / 1152921504606846976⟩], ![⟨(-35192884387 : ℚ) / 576460752303423488, (35192883935 : ℚ) / 576460752303423488⟩, ⟨(-1230560033 : ℚ) / 288230376151711744, (2461120061 : ℚ) / 576460752303423488⟩, ⟨(-3636320301 : ℚ) / 1152921504606846976, (3636320301 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state54, box54⟩

end ABCFlow.N0ReturnTangent.Q3
