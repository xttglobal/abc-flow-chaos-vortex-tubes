/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-8016565 : ℚ) / 144115188075855872, (64132633 : ℚ) / 1152921504606846976⟩, ⟨(-15187605 : ℚ) / 1152921504606846976, (3796901 : ℚ) / 288230376151711744⟩, ⟨(-9573871 : ℚ) / 1152921504606846976, (4786935 : ℚ) / 576460752303423488⟩], ![⟨(-4592258073 : ℚ) / 576460752303423488, (2296129065 : ℚ) / 288230376151711744⟩, ⟨(-614794067 : ℚ) / 576460752303423488, (1229588143 : ℚ) / 1152921504606846976⟩, ⟨(-56404299 : ℚ) / 144115188075855872, (451234391 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state42, box42⟩

end ABCFlow.Leg3Tangent.Q1
