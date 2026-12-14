/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-3886547867 : ℚ) / 288230376151711744, (3886547885 : ℚ) / 288230376151711744⟩, ⟨(-24776943169 : ℚ) / 1152921504606846976, (24776943169 : ℚ) / 1152921504606846976⟩, ⟨(-10368846055 : ℚ) / 576460752303423488, (1296105757 : ℚ) / 72057594037927936⟩], ![⟨(-207910043231 : ℚ) / 1152921504606846976, (103955021707 : ℚ) / 576460752303423488⟩, ⟨(-51258425711 : ℚ) / 288230376151711744, (3203651607 : ℚ) / 18014398509481984⟩, ⟨(-85248756197 : ℚ) / 576460752303423488, (21312189049 : ℚ) / 144115188075855872⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state71, box71⟩

end ABCFlow.Leg4Tangent.Q2
