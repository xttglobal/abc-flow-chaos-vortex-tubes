/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-392250959611 : ℚ) / 1152921504606846976, (392250959887 : ℚ) / 1152921504606846976⟩, ⟨(-245070398047 : ℚ) / 576460752303423488, (245070398051 : ℚ) / 576460752303423488⟩, ⟨(-100221915899 : ℚ) / 288230376151711744, (400887663589 : ℚ) / 1152921504606846976⟩], ![⟨(-351156963573 : ℚ) / 144115188075855872, (702313926929 : ℚ) / 288230376151711744⟩, ⟨(-1593760393115 : ℚ) / 576460752303423488, (199220049139 : ℚ) / 72057594037927936⟩, ⟨(-2526503883051 : ℚ) / 1152921504606846976, (315812985381 : ℚ) / 144115188075855872⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state112, box112⟩

end ABCFlow.N0ReturnTangent.Q3
