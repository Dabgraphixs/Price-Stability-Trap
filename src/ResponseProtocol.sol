// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.12;

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

interface AggregatorV3Interface {
    function latestRoundData()
        external
        view
        returns (
            uint80,
            int256 answer,
            uint256,
            uint256,
            uint80
        );
}

struct PriceOutput {
    int256 price;
    int256 lastPrice;
}

contract PriceTrap is ITrap {
    // Example Chainlink ETH/USD feed — replace with your target feed
    address private constant PRICE_FEED =
        0x694AA1769357215DE4FAC081bf1f309aDC325306;

    // Store last confirmed price (updated by responder)
    int256 public lastObservedPrice;

    constructor() {
        (, int256 p, , , ) = AggregatorV3Interface(PRICE_FEED)
            .latestRoundData();
        lastObservedPrice = p;
    }

    // ---------------------
    // Drosera: COLLECT STEP
    // ---------------------
    function collect() external view returns (bytes memory) {
        (, int256 latestPrice, , , ) = AggregatorV3Interface(PRICE_FEED)
            .latestRoundData();

        return abi.encode(
            PriceOutput({
                price: latestPrice,
                lastPrice: lastObservedPrice
            })
        );
    }

    // ------------------------
    // Drosera: SHOULD RESPOND?
    // ------------------------
    function shouldRespond(
        bytes[] calldata data
    ) external pure returns (bool, bytes memory) {
        // Planner safety
        if (data.length == 0 || data[0].length == 0) {
            return (false, bytes(""));
        }

        PriceOutput memory o = abi.decode(data[0], (PriceOutput));

        // Edge case prevention
        if (o.lastPrice <= 0) return (false, bytes(""));

        int256 diff = o.price - o.lastPrice;
        if (diff < 0) diff = -diff;

        // deviation%
        int256 deviation = (diff * 100) / o.lastPrice;

        bool broken = deviation >= 10;

        if (broken) {
            // Return both prices to responder
            return (true, abi.encode(o.price, o.lastPrice));
        }

        return (false, bytes(""));
    }

    // Responder updates the last observed price after handling event
    function updateLastPrice(int256 newPrice) external {
        lastObservedPrice = newPrice;
    }
}
