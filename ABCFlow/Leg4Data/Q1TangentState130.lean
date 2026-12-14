/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-1482519803613 : ℚ) / 288230376151711744, (2965039608899 : ℚ) / 576460752303423488⟩, ⟨(-757527894719 : ℚ) / 1152921504606846976, (757527894737 : ℚ) / 1152921504606846976⟩, ⟨(-13208387887 : ℚ) / 72057594037927936, (105667103099 : ℚ) / 576460752303423488⟩], ![⟨(-5039031688539 : ℚ) / 144115188075855872, (10078063375991 : ℚ) / 288230376151711744⟩, ⟨(-2517221770691 : ℚ) / 576460752303423488, (629305442673 : ℚ) / 144115188075855872⟩, ⟨(-344927145523 : ℚ) / 288230376151711744, (1379708582095 : ℚ) / 1152921504606846976⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state130, box130⟩

end ABCFlow.Leg4Tangent.Q1
