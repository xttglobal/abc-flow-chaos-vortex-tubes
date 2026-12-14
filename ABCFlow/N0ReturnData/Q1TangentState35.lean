/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-3864067 : ℚ) / 288230376151711744, (15456291 : ℚ) / 1152921504606846976⟩, ⟨(-829025 : ℚ) / 144115188075855872, (3316107 : ℚ) / 576460752303423488⟩, ⟨(-1213271 : ℚ) / 576460752303423488, (1213271 : ℚ) / 576460752303423488⟩], ![⟨(-2593695833 : ℚ) / 1152921504606846976, (2593695865 : ℚ) / 1152921504606846976⟩, ⟨(-116398069 : ℚ) / 144115188075855872, (931184565 : ℚ) / 1152921504606846976⟩, ⟨(-110433313 : ℚ) / 576460752303423488, (110433313 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state35, box35⟩

end ABCFlow.N0ReturnTangent.Q1
