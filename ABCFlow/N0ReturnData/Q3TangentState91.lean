/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-119336408451 : ℚ) / 288230376151711744, (477345634533 : ℚ) / 1152921504606846976⟩, ⟨(-19772670779 : ℚ) / 288230376151711744, (39545341561 : ℚ) / 576460752303423488⟩, ⟨(-5777263399 : ℚ) / 144115188075855872, (46218107193 : ℚ) / 1152921504606846976⟩], ![⟨(-3860128089525 : ℚ) / 1152921504606846976, (1930064043609 : ℚ) / 576460752303423488⟩, ⟨(-152761733743 : ℚ) / 288230376151711744, (152761733741 : ℚ) / 288230376151711744⟩, ⟨(-177783366079 : ℚ) / 576460752303423488, (177783366079 : ℚ) / 576460752303423488⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state91, box91⟩

end ABCFlow.N0ReturnTangent.Q3
