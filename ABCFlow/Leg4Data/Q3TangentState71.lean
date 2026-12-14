/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-7809248849 : ℚ) / 576460752303423488, (488077997 : ℚ) / 36028797018963968⟩, ⟨(-12443167105 : ℚ) / 576460752303423488, (6221583549 : ℚ) / 288230376151711744⟩, ⟨(-20836718907 : ℚ) / 1152921504606846976, (20836718905 : ℚ) / 1152921504606846976⟩], ![⟨(-104463045303 : ℚ) / 576460752303423488, (208926091781 : ℚ) / 1152921504606846976⟩, ⟨(-206233525771 : ℚ) / 1152921504606846976, (103116762887 : ℚ) / 576460752303423488⟩, ⟨(-171560279923 : ℚ) / 1152921504606846976, (85780139961 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state71, box71⟩

end ABCFlow.Leg4Tangent.Q3
