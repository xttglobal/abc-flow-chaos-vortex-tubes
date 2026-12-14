/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-44574909 : ℚ) / 288230376151711744, (178299713 : ℚ) / 1152921504606846976⟩, ⟨(-18401571 : ℚ) / 576460752303423488, (36803155 : ℚ) / 1152921504606846976⟩, ⟨(-14535893 : ℚ) / 576460752303423488, (3633973 : ℚ) / 144115188075855872⟩], ![⟨(-18231916543 : ℚ) / 1152921504606846976, (4557979071 : ℚ) / 288230376151711744⟩, ⟨(-1480976147 : ℚ) / 1152921504606846976, (185122017 : ℚ) / 144115188075855872⟩, ⟨(-720458393 : ℚ) / 1152921504606846976, (720458395 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state46, box46⟩

end ABCFlow.N0ReturnTangent.Q3
