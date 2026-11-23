
.. _program_listing_file_include_sgpl_operations_unary_Negate.hpp:

Program Listing for File Negate.hpp
===================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_unary_Negate.hpp>` (``include/sgpl/operations/unary/Negate.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_UNARY_NEGATE_HPP_INCLUDE
   #define SGPL_OPERATIONS_UNARY_NEGATE_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   
   struct Negate {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
       core.registers[ inst.args[0] ] = -core.registers[ inst.args[0] ];
     }
   
     static std::string name() { return "Negate"; }
   
     static size_t prevalence() { return 1; }
   
     static size_t num_registers_to_print() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "summary", "a = -a" },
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
   
   #endif // #ifndef SGPL_OPERATIONS_UNARY_NEGATE_HPP_INCLUDE
