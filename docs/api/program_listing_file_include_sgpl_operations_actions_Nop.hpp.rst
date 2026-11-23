
.. _program_listing_file_include_sgpl_operations_actions_Nop.hpp:

Program Listing for File Nop.hpp
================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_actions_Nop.hpp>` (``include/sgpl/operations/actions/Nop.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_ACTIONS_NOP_HPP_INCLUDE
   #define SGPL_OPERATIONS_ACTIONS_NOP_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   #include "../../utility/ThreadLocalRandom.hpp"
   
   namespace sgpl {
   
   template< size_t NumRngTouches=0, size_t Prevalence=1 >
   struct Nop {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>&,
       const sgpl::Instruction<Spec>&,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
       for (size_t i{}; i < NumRngTouches; ++i ) {
         sgpl::tlrand.Get().StepEngine();
       }
     }
   
     static std::string name() { return uit_emp::to_string("Nop-", NumRngTouches); }
   
     static size_t prevalence() { return Prevalence; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       return std::map<std::string, std::string>{
         { "summary", "perform no operation" },
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "nop",
       };
     }
   
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_ACTIONS_NOP_HPP_INCLUDE
