/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-93401187489 : ℚ) / 1152921504606846976, (93401187693 : ℚ) / 1152921504606846976⟩, ⟨(-20843248461 : ℚ) / 576460752303423488, (41686496931 : ℚ) / 1152921504606846976⟩, ⟨(-32198402427 : ℚ) / 576460752303423488, (32198402425 : ℚ) / 576460752303423488⟩], ![⟨(-384519899645 : ℚ) / 576460752303423488, (384519899325 : ℚ) / 576460752303423488⟩, ⟨(-162199546581 : ℚ) / 576460752303423488, (10137471661 : ℚ) / 36028797018963968⟩, ⟨(-499933541605 : ℚ) / 1152921504606846976, (62491692701 : ℚ) / 144115188075855872⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state80, box80⟩

end ABCFlow.N0ReturnTangent.Q3
