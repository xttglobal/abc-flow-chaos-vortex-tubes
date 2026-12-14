/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlockFiveSevenEndpoints
import ABCFlow.KAMCoreIIJetBlockFiveSevenRecurrences
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStepFive
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent5_0_valid,tangent5_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStepFive

namespace ABCFlow.KAMCoreIIJetStepSix
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent6_0_valid,tangent6_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStepSix

namespace ABCFlow.KAMCoreIIJetStepSeven
open ScaledJetChecker KAMCoreIIPrecise

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent7_0_valid,tangent7_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStepSeven
