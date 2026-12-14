/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-48419677399 : ℚ) / 1152921504606846976, (24209838793 : ℚ) / 576460752303423488⟩, ⟨(-37368454801 : ℚ) / 1152921504606846976, (37368454815 : ℚ) / 1152921504606846976⟩, ⟨(-42231093179 : ℚ) / 1152921504606846976, (5278886647 : ℚ) / 144115188075855872⟩], ![⟨(-52032173349 : ℚ) / 144115188075855872, (104064346551 : ℚ) / 288230376151711744⟩, ⟨(-291792453637 : ℚ) / 1152921504606846976, (291792453619 : ℚ) / 1152921504606846976⟩, ⟨(-82020965001 : ℚ) / 288230376151711744, (164041930003 : ℚ) / 576460752303423488⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state76, box76⟩

end ABCFlow.N0ReturnTangent.Q3
