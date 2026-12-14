/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-590633363 : ℚ) / 576460752303423488, (590632791 : ℚ) / 576460752303423488⟩, ⟨(-379025985 : ℚ) / 1152921504606846976, (379025975 : ℚ) / 1152921504606846976⟩, ⟨(-318462315 : ℚ) / 1152921504606846976, (318462315 : ℚ) / 1152921504606846976⟩], ![⟨(-35170308511 : ℚ) / 576460752303423488, (70340617439 : ℚ) / 1152921504606846976⟩, ⟨(-4916219761 : ℚ) / 1152921504606846976, (4916219763 : ℚ) / 1152921504606846976⟩, ⟨(-3631023745 : ℚ) / 1152921504606846976, (1815511873 : ℚ) / 576460752303423488⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state54, box54⟩

end ABCFlow.N0ReturnTangent.Q2
