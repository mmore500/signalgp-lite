
.. _program_listing_file_include_sgpl_algorithm_mutate_bytes.hpp:

Program Listing for File mutate_bytes.hpp
=========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_algorithm_mutate_bytes.hpp>` (``include/sgpl/algorithm/mutate_bytes.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_ALGORITHM_MUTATE_BYTES_HPP_INCLUDE
   #define SGPL_ALGORITHM_MUTATE_BYTES_HPP_INCLUDE
   
   #include <cstddef>
   
   #include "../../../third-party/conduit/include/uit_emp/polyfill/span.hpp"
   
   #include "../utility/ThreadLocalRandom.hpp"
   
   namespace sgpl {
   
   void mutate_bytes(const std::span<std::byte> target) {
   
     const size_t idx = sgpl::tlrand.Get().GetUInt(
       target.size_bytes()
     );
   
     target[ idx ] = sgpl::tlrand.GetByte();
   
   }
   
   
   void mutate_bytes(const std::span<std::byte> target, const size_t num_muts) {
   
     for (size_t i{}; i < num_muts; ++i) mutate_bytes(target);
   
   }
   
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_ALGORITHM_MUTATE_BYTES_HPP_INCLUDE
