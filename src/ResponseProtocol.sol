// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

contract PriceResponder {
    int256 public lastPrice;
    int256 public prevPrice;

    event PriceAlert(int256 newPrice, int256 previousPrice);

    // Must match the trap’s encoded payload: (int256, int256)
    function responseCallback(int256 price, int256 lastPrice_) external {
        prevPrice = lastPrice_;
        lastPrice = price;

        emit PriceAlert(price, lastPrice_);
    }
}
