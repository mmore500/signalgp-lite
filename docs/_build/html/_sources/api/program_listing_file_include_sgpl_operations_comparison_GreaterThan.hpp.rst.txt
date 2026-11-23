
.. _program_listing_file_include_sgpl_operations_comparison_GreaterThan.hpp:

Program Listing for File GreaterThan.hpp
========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_comparison_GreaterThan.hpp>` (``include/sgpl/operations/comparison/GreaterThan.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_COMPARISON_GREATERTHAN_HPP_INCLUDE
   #define SGPL_OPERATIONS_COMPARISON_GREATERTHAN_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   
   struct GreaterThan {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
       const size_t a = inst.args[0], b = inst.args[1], c = inst.args[2];
       core.registers[a] = core.registers[b] > core.registers[c];
     }
   
     static std::string name() { return "Greater Than"; }
   
     static size_t prevalence() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "argument b", uit_emp::to_string( static_cast<int>( inst.args[1] ) ) },
         { "argument c", uit_emp::to_string( static_cast<int>( inst.args[2] ) ) },
         { "summary", "a = ( b > c )" },
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "calculation",
         "intrinsic",
         "op",
       };
     }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_COMPARISON_GREATERTHAN_HPP_INCLUDE
