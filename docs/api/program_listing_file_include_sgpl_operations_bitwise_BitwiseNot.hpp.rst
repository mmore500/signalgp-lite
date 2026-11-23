
.. _program_listing_file_include_sgpl_operations_bitwise_BitwiseNot.hpp:

Program Listing for File BitwiseNot.hpp
=======================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_bitwise_BitwiseNot.hpp>` (``include/sgpl/operations/bitwise/BitwiseNot.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_BITWISE_BITWISENOT_HPP_INCLUDE
   #define SGPL_OPERATIONS_BITWISE_BITWISENOT_HPP_INCLUDE
   
   #include <algorithm>
   #include <cstddef>
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   
   struct BitwiseNot {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
       const size_t a = inst.args[0], b = inst.args[1];
   
       std::transform(
         reinterpret_cast<std::byte*>( &core.registers[b] ),
         reinterpret_cast<std::byte*>( &core.registers[b] )
           + sizeof( core.registers[b] ),
         reinterpret_cast<std::byte*>( &core.registers[a] ),
         [](const std::byte b){ return ~b; }
       );
     }
   
     static std::string name() { return "Bitwise Not"; }
   
     static size_t prevalence() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "argument b", uit_emp::to_string( static_cast<int>( inst.args[1] ) ) },
         { "summary", "a = ~b" },
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "bitwise",
         "calculation",
         "intrinsic",
         "op",
       };
     }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_BITWISE_BITWISENOT_HPP_INCLUDE
