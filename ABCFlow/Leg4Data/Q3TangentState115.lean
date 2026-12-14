/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-260875819973 : ℚ) / 576460752303423488, (32609477399 : ℚ) / 72057594037927936⟩, ⟨(-313327781167 : ℚ) / 576460752303423488, (313327781169 : ℚ) / 576460752303423488⟩, ⟨(-437148741021 : ℚ) / 1152921504606846976, (437148741019 : ℚ) / 1152921504606846976⟩], ![⟨(-3834523610565 : ℚ) / 1152921504606846976, (958630902891 : ℚ) / 288230376151711744⟩, ⟨(-2119300840661 : ℚ) / 576460752303423488, (4238601681325 : ℚ) / 1152921504606846976⟩, ⟨(-1440566195193 : ℚ) / 576460752303423488, (2881132390379 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state115, box115⟩

end ABCFlow.Leg4Tangent.Q3
