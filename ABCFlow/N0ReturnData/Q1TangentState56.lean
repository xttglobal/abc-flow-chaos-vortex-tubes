/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-497613605 : ℚ) / 288230376151711744, (248806885 : ℚ) / 144115188075855872⟩, ⟨(-196367563 : ℚ) / 288230376151711744, (785470259 : ℚ) / 1152921504606846976⟩, ⟨(-319962077 : ℚ) / 576460752303423488, (639924153 : ℚ) / 1152921504606846976⟩], ![⟨(-96994204047 : ℚ) / 1152921504606846976, (48497102457 : ℚ) / 576460752303423488⟩, ⟨(-4348771427 : ℚ) / 576460752303423488, (4348771429 : ℚ) / 576460752303423488⟩, ⟨(-1656903029 : ℚ) / 288230376151711744, (1656903029 : ℚ) / 288230376151711744⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state56, box56⟩

end ABCFlow.N0ReturnTangent.Q1
