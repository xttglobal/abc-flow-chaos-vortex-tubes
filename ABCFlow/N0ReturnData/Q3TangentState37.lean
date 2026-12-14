/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-12328949 : ℚ) / 576460752303423488, (12328957 : ℚ) / 576460752303423488⟩, ⟨(-8718055 : ℚ) / 1152921504606846976, (8718077 : ℚ) / 1152921504606846976⟩, ⟨(-940465 : ℚ) / 288230376151711744, (940465 : ℚ) / 288230376151711744⟩], ![⟨(-1902737377 : ℚ) / 576460752303423488, (951368673 : ℚ) / 288230376151711744⟩, ⟨(-259528993 : ℚ) / 288230376151711744, (519057977 : ℚ) / 576460752303423488⟩, ⟨(-277314429 : ℚ) / 1152921504606846976, (277314429 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state37, box37⟩

end ABCFlow.N0ReturnTangent.Q3
