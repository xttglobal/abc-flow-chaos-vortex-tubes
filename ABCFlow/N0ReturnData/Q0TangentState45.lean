/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-35767493 : ℚ) / 288230376151711744, (143069959 : ℚ) / 1152921504606846976⟩, ⟨(-14860149 : ℚ) / 576460752303423488, (3715037 : ℚ) / 144115188075855872⟩, ⟨(-1415337 : ℚ) / 72057594037927936, (22645393 : ℚ) / 1152921504606846976⟩], ![⟨(-15370920611 : ℚ) / 1152921504606846976, (3842730169 : ℚ) / 288230376151711744⟩, ⟨(-1383379775 : ℚ) / 1152921504606846976, (691689891 : ℚ) / 576460752303423488⟩, ⟨(-634095227 : ℚ) / 1152921504606846976, (634095227 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state45, box45⟩

end ABCFlow.N0ReturnTangent.Q0
