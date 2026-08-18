/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid yul code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

object "DecompiledContract" {
    object "runtime" {
        code {
            
            function selector() -> s {
                s := div(calldataload(0), 0x100000000000000000000000000000000000000000000000000000000)
            }
            
            function castToAddress(x) -> a {
                a := and(x, 0xffffffffffffffffffffffffffffffffffffffff)
            }
            
            switch selector()
            
            /*
            * @custom:signature    name() public view returns (string memory)
            */
            case 0x06fdde03 {
                if and(sload(0x03), 0x01) {
                    if iszero(eq(and(sload(0x03), 0x01), lt(shr(0x01, sload(0x03)), 0x20))) {
                        mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                        mstore(0x04, 0x22)
                        mstore(0x40, add(mload(0x40), add(0x20, mul(div(add(0x1f, shr(0x01, sload(0x03))), 0x20), 0x20))))
                        mstore(0x80, shr(0x01, sload(0x03)))
                        if and(sload(0x03), 0x01) {
                            if iszero(eq(and(sload(0x03), 0x01), lt(shr(0x01, sload(0x03)), 0x20))) {
                                mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                                mstore(0x04, 0x22)
                                if iszero(shr(0x01, sload(0x03))) {
                                    if lt(0x1f, shr(0x01, sload(0x03))) {
                                        mstore(0, 0x03)
                                        mstore(0xa0, sload(sha3(0, 0x20)))
                                        if gt(add(add(0x20, mload(0x40)), shr(0x01, sload(0x03))), add(0x20, add(0x20, mload(0x40)))) {
                                            mstore(0xa0, 0x20)
                                            mstore(0xc0, mload(mload(0x40)))
                                            if iszero(lt(0, mload(mload(0x40)))) {
                                                if iszero(gt(0, mload(mload(0x40)))) {
                                                    mstore(0xe0, 0)
                                                    return(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), mload(0x40))), mload(0x40)))
                                                    return(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), mload(0x40))), mload(0x40)))
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    burn(uint256 arg0) public payable
            * @param                arg0 ["uint256", "bytes32", "int256"]
            */
            case 0x42966c68 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x20)) {
                    if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                        mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                        mstore(0x20, 0)
                        if iszero(lt(sload(sha3(0, 0x40)), calldataload(0x04))) { revert(0, 0); } else {
                            mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                            mstore(0x84, 0x20)
                            mstore(0xa4, 0x22)
                            mstore(0xc4, 0x45524332303a206275726e20616d6f756e7420657863656564732062616c616e)
                            mstore(0xe4, 0x6365000000000000000000000000000000000000000000000000000000000000)
                            mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                            mstore(0x20, 0)
                            sstore(sha3(0, 0x40), sub(sload(sha3(0, 0x40)), calldataload(0x04)))
                            sstore(0x02, sub(sload(0x02), calldataload(0x04)))
                            mstore(0x80, calldataload(0x04))
                            log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff), 0)
                            mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                            mstore(0x84, 0x20)
                            mstore(0xa4, 0x21)
                            mstore(0xc4, 0x45524332303a206275726e2066726f6d20746865207a65726f20616464726573)
                            mstore(0xe4, 0x7300000000000000000000000000000000000000000000000000000000000000)
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    transfer(address arg0, uint256 arg1) public payable returns (bool)
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0xa9059cbb {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                            if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) {
                                mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                mstore(0x20, 0)
                                if iszero(lt(sload(sha3(0, 0x40)), calldataload(0x24))) { revert(0, 0); } else {
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x26)
                                    mstore(0xc4, 0x45524332303a207472616e7366657220616d6f756e7420657863656564732062)
                                    mstore(0xe4, 0x616c616e63650000000000000000000000000000000000000000000000000000)
                                    mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, caller()))
                                    mstore(0x20, 0)
                                    sstore(sha3(0, 0x40), sub(sload(sha3(0, 0x40)), calldataload(0x24)))
                                    mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                    sstore(sha3(0, 0x40), add(calldataload(0x24), sload(sha3(0, 0x40))))
                                    mstore(0x80, calldataload(0x24))
                                    log3(mload(0x40), sub(add(mload(0x40), 0x20), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, and(0xffffffffffffffffffffffffffffffffffffffff, caller()), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x80, iszero(iszero(0x01)))
                                    return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x23)
                                    mstore(0xc4, 0x45524332303a207472616e7366657220746f20746865207a65726f2061646472)
                                    mstore(0xe4, 0x6573730000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x25)
                                    mstore(0xc4, 0x45524332303a207472616e736665722066726f6d20746865207a65726f206164)
                                    mstore(0xe4, 0x6472657373000000000000000000000000000000000000000000000000000000)
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    coToken() public view returns (address)
            */
            case 0x7f9864f7 {
                mstore(0x80, and(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), 0xffffffffffffffffffffffffffffffffffffffff))
                return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
            }
            
            /*
            * @custom:signature    increaseAllowance(address arg0, uint256 arg1) public payable returns (bool)
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0x39509351 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, caller()))
                        mstore(0x20, 0x01)
                        mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, calldataload(0x04)))
                        mstore(0x20, sha3(0, 0x40))
                        if iszero(gt(sload(sha3(0, 0x40)), not(calldataload(0x24)))) {
                            mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                            mstore(0x04, 0x11)
                            if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                                if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) { revert(0, 0); } else {
                                    mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, caller()))
                                    mstore(0x20, 0x01)
                                    mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x20, sha3(0, 0x40))
                                    sstore(sha3(0, 0x40), add(sload(sha3(0, 0x40)), calldataload(0x24)))
                                    mstore(0x80, add(sload(sha3(0, 0x40)), calldataload(0x24)))
                                    log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925, and(0xffffffffffffffffffffffffffffffffffffffff, caller()), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x80, iszero(iszero(0x01)))
                                    return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x22)
                                    mstore(0xc4, 0x45524332303a20617070726f766520746f20746865207a65726f206164647265)
                                    mstore(0xe4, 0x7373000000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x24)
                                    mstore(0xc4, 0x45524332303a20617070726f76652066726f6d20746865207a65726f20616464)
                                    mstore(0xe4, 0x7265737300000000000000000000000000000000000000000000000000000000)
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    decreaseAllowance(address arg0, uint256 arg1) public payable returns (bool)
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0xa457c2d7 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, caller()))
                        mstore(0x20, 0x01)
                        mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, calldataload(0x04)))
                        mstore(0x20, sha3(0, 0x40))
                        if iszero(lt(sload(sha3(0, 0x40)), calldataload(0x24))) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                            mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                            mstore(0x84, 0x20)
                            mstore(0xa4, 0x25)
                            mstore(0xc4, 0x45524332303a2064656372656173656420616c6c6f77616e63652062656c6f77)
                            mstore(0xe4, 0x207a65726f000000000000000000000000000000000000000000000000000000)
                            if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                                if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) { revert(0, 0); } else {
                                    mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, caller()))
                                    mstore(0x20, 0x01)
                                    mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x20, sha3(0, 0x40))
                                    sstore(sha3(0, 0x40), sub(sload(sha3(0, 0x40)), calldataload(0x24)))
                                    mstore(0x80, sub(sload(sha3(0, 0x40)), calldataload(0x24)))
                                    log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925, and(0xffffffffffffffffffffffffffffffffffffffff, caller()), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x80, iszero(iszero(0x01)))
                                    return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x22)
                                    mstore(0xc4, 0x45524332303a20617070726f766520746f20746865207a65726f206164647265)
                                    mstore(0xe4, 0x7373000000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x24)
                                    mstore(0xc4, 0x45524332303a20617070726f76652066726f6d20746865207a65726f20616464)
                                    mstore(0xe4, 0x7265737300000000000000000000000000000000000000000000000000000000)
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    withdraw(uint256 arg0) public payable
            * @param                arg0 ["uint256", "bytes32", "int256"]
            */
            case 0x2e1a7d4d {
                if iszero(slt(sub(calldatasize(), 0x04), 0x20)) {
                    if and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)) {
                        if calldataload(0x04) {
                            if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                                mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                mstore(0x20, 0)
                                if iszero(lt(sload(sha3(0, 0x40)), calldataload(0x04))) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x22)
                                    mstore(0xc4, 0x45524332303a206275726e20616d6f756e7420657863656564732062616c616e)
                                    mstore(0xe4, 0x6365000000000000000000000000000000000000000000000000000000000000)
                                    mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x20, 0)
                                    sstore(sha3(0, 0x40), sub(sload(sha3(0, 0x40)), calldataload(0x04)))
                                    sstore(0x02, sub(sload(0x02), calldataload(0x04)))
                                    mstore(0x80, calldataload(0x04))
                                    log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff), 0)
                                    mstore(0xa4, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0xc4, calldataload(0x04))
                                    mstore(0x80, add(sub(add(0x64, mload(0x40)), mload(0x40)), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))
                                    mstore(0x40, add(0x64, mload(0x40)))
                                    mstore(0xa0, or(0xa9059cbb00000000000000000000000000000000000000000000000000000000, and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff, mload(add(mload(0x40), 0x20)))))
                                    mstore(0x40, add(0x40, mload(0x40)))
                                    mstore(0xe4, 0x20)
                                    mstore(0x0104, 0x5361666545524332303a206c6f772d6c6576656c2063616c6c206661696c6564)
                                    if iszero(lt(selfbalance(), 0)) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                        mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                        mstore(0x0128, 0x20)
                                        mstore(0x0148, 0x26)
                                        mstore(0x0168, 0x416464726573733a20696e73756666696369656e742062616c616e636520666f)
                                        mstore(0x0188, 0x722063616c6c0000000000000000000000000000000000000000000000000000)
                                        if iszero(lt(0, mload(mload(0x40)))) {
                                            if iszero(gt(0, mload(mload(0x40)))) {
                                                mstore(0x0168, 0)
                                                call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)
                                                if eq(returndatasize(), 0) {
                                                    if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                        if iszero(mload(0x60)) { revert(0x80, mload(0x60)); } else {
                                                            mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                            mstore(0x0128, 0x20)
                                                            mstore(0x0148, mload(mload(0x40)))
                                                            if iszero(lt(0, mload(mload(0x40)))) {
                                                                if iszero(gt(0, mload(mload(0x40)))) { revert(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), add(0x04, mload(0x40)))), mload(0x40))); } else {
                                                                    mstore(0x0188, 0)
                                                                    mstore(0x0168, mload(add(0, add(mload(0x40), 0x20))))
                                                                    if iszero(lt(0x20, mload(mload(0x40)))) {
                                                                    }
                                                                    if mload(0x60) {
                                                                        if eq(0, mload(0x60)) {
                                                                            if iszero(slt(sub(add(0x80, mload(0x60)), 0x80), 0x20)) {
                                                                                if eq(mload(0x80), iszero(iszero(mload(0x80)))) {
                                                                                    if mload(0x80) { revert(0, 0); } else {
                                                                                        mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                        mstore(0x0128, 0x20)
                                                                                        mstore(0x0148, 0x2a)
                                                                                        mstore(0x0168, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                        mstore(0x0188, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                        if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                            mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                            mstore(0x0128, 0x20)
                                                                                            mstore(0x0148, 0x1d)
                                                                                            mstore(0x0168, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                            mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x3f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                                                                            mstore(0x0124, returndatasize())
                                                                                            returndatacopy(add(mload(0x40), 0x20), 0, returndatasize())
                                                                                            if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                                                                if iszero(mload(mload(0x40))) { revert(add(0x20, mload(0x40)), mload(mload(0x40))); } else {
                                                                                                    if mload(mload(0x40)) {
                                                                                                        if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                                            mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                            mstore(0x0168, 0x20)
                                                                                                            mstore(0x0188, 0x1d)
                                                                                                            mstore(0x01a8, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                                            if eq(0, mload(mload(0x40))) {
                                                                                                                if eq(0, mload(mload(0x40))) { revert(0, 0); } else {
                                                                                                                    mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x0168, 0x20)
                                                                                                                    mstore(0x0188, 0x2a)
                                                                                                                    mstore(0x01a8, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                                                    mstore(0x01c8, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x84, 0x20)
                                                                                                                    mstore(0xa4, 0x21)
                                                                                                                    mstore(0xc4, 0x45524332303a206275726e2066726f6d20746865207a65726f20616464726573)
                                                                                                                    mstore(0xe4, 0x7300000000000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x84, 0x20)
                                                                                                                    mstore(0xa4, 0x0b)
                                                                                                                    mstore(0xc4, 0x616d6f756e742069732030000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x84, 0x20)
                                                                                                                    mstore(0xa4, 0x0b)
                                                                                                                    mstore(0xc4, 0x6e6f20636f2d746f6b656e000000000000000000000000000000000000000000)
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    burnFrom(address arg0, uint256 arg1) public payable
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0x79cc6790 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, calldataload(0x04)))
                        mstore(0x20, 0x01)
                        mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, caller()))
                        mstore(0x20, sha3(0, 0x40))
                        if eq(sload(sha3(0, 0x40)), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
                            if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) {
                                mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                mstore(0x20, 0)
                                if iszero(lt(sload(sha3(0, 0x40)), calldataload(0x24))) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x22)
                                    mstore(0xc4, 0x45524332303a206275726e20616d6f756e7420657863656564732062616c616e)
                                    mstore(0xe4, 0x6365000000000000000000000000000000000000000000000000000000000000)
                                    mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x20, 0)
                                    sstore(sha3(0, 0x40), sub(sload(sha3(0, 0x40)), calldataload(0x24)))
                                    sstore(0x02, sub(sload(0x02), calldataload(0x24)))
                                    mstore(0x80, calldataload(0x24))
                                    log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff), 0)
                                    mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                    mstore(0x84, 0x20)
                                    mstore(0xa4, 0x21)
                                    mstore(0xc4, 0x45524332303a206275726e2066726f6d20746865207a65726f20616464726573)
                                    mstore(0xe4, 0x7300000000000000000000000000000000000000000000000000000000000000)
                                    if iszero(lt(sload(sha3(0, 0x40)), calldataload(0x24))) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                        mstore(0x84, 0x20)
                                        mstore(0xa4, 0x1d)
                                        mstore(0xc4, 0x45524332303a20696e73756666696369656e7420616c6c6f77616e6365000000)
                                        if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) {
                                            if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) { revert(0, 0); } else {
                                                mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                mstore(0x84, 0x20)
                                                mstore(0xa4, 0x22)
                                                mstore(0xc4, 0x45524332303a20617070726f766520746f20746865207a65726f206164647265)
                                                mstore(0xe4, 0x7373000000000000000000000000000000000000000000000000000000000000)
                                                mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                mstore(0x84, 0x20)
                                                mstore(0xa4, 0x24)
                                                mstore(0xc4, 0x45524332303a20617070726f76652066726f6d20746865207a65726f20616464)
                                                mstore(0xe4, 0x7265737300000000000000000000000000000000000000000000000000000000)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    Unresolved_23b872dd(address arg0) public pure
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            */
            case 0x23b872dd {
                if iszero(slt(sub(calldatasize(), 0x04), 0x60)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                    }
                }
            }
            
            /*
            * @custom:signature    minter() public view returns (address)
            */
            case 0x07546172 {
                mstore(0x80, and(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x06)), 0xffffffffffffffffffffffffffffffffffffffff))
                return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
            }
            
            /*
            * @custom:signature    withdrawTo(address arg0, uint256 arg1) public payable
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0x205c2878 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        if and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)) {
                            if calldataload(0x24) {
                                if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                                    mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x20, 0)
                                    if iszero(lt(sload(sha3(0, 0x40)), calldataload(0x24))) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                        mstore(0x84, 0x20)
                                        mstore(0xa4, 0x22)
                                        mstore(0xc4, 0x45524332303a206275726e20616d6f756e7420657863656564732062616c616e)
                                        mstore(0xe4, 0x6365000000000000000000000000000000000000000000000000000000000000)
                                        mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                        mstore(0x20, 0)
                                        sstore(sha3(0, 0x40), sub(sload(sha3(0, 0x40)), calldataload(0x24)))
                                        sstore(0x02, sub(sload(0x02), calldataload(0x24)))
                                        mstore(0x80, calldataload(0x24))
                                        log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff), 0)
                                        mstore(0xa4, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                        mstore(0xc4, calldataload(0x24))
                                        mstore(0x80, add(sub(add(0x64, mload(0x40)), mload(0x40)), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))
                                        mstore(0x40, add(0x64, mload(0x40)))
                                        mstore(0xa0, or(0xa9059cbb00000000000000000000000000000000000000000000000000000000, and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff, mload(add(mload(0x40), 0x20)))))
                                        mstore(0x40, add(0x40, mload(0x40)))
                                        mstore(0xe4, 0x20)
                                        mstore(0x0104, 0x5361666545524332303a206c6f772d6c6576656c2063616c6c206661696c6564)
                                        if iszero(lt(selfbalance(), 0)) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                            mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                            mstore(0x0128, 0x20)
                                            mstore(0x0148, 0x26)
                                            mstore(0x0168, 0x416464726573733a20696e73756666696369656e742062616c616e636520666f)
                                            mstore(0x0188, 0x722063616c6c0000000000000000000000000000000000000000000000000000)
                                            if iszero(lt(0, mload(mload(0x40)))) {
                                                if iszero(gt(0, mload(mload(0x40)))) {
                                                    mstore(0x0168, 0)
                                                    call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)
                                                    if eq(returndatasize(), 0) {
                                                        if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                            if iszero(mload(0x60)) { revert(0x80, mload(0x60)); } else {
                                                                mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                mstore(0x0128, 0x20)
                                                                mstore(0x0148, mload(mload(0x40)))
                                                                if iszero(lt(0, mload(mload(0x40)))) {
                                                                    if iszero(gt(0, mload(mload(0x40)))) { revert(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), add(0x04, mload(0x40)))), mload(0x40))); } else {
                                                                        mstore(0x0188, 0)
                                                                        mstore(0x0168, mload(add(0, add(mload(0x40), 0x20))))
                                                                        if iszero(lt(0x20, mload(mload(0x40)))) {
                                                                        }
                                                                        if mload(0x60) {
                                                                            if eq(0, mload(0x60)) {
                                                                                if iszero(slt(sub(add(0x80, mload(0x60)), 0x80), 0x20)) {
                                                                                    if eq(mload(0x80), iszero(iszero(mload(0x80)))) {
                                                                                        if mload(0x80) { revert(0, 0); } else {
                                                                                            mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                            mstore(0x0128, 0x20)
                                                                                            mstore(0x0148, 0x2a)
                                                                                            mstore(0x0168, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                            mstore(0x0188, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                            if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                                mstore(0x0124, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                mstore(0x0128, 0x20)
                                                                                                mstore(0x0148, 0x1d)
                                                                                                mstore(0x0168, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                                mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x3f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                                                                                mstore(0x0124, returndatasize())
                                                                                                returndatacopy(add(mload(0x40), 0x20), 0, returndatasize())
                                                                                                if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                                                                    if iszero(mload(mload(0x40))) { revert(add(0x20, mload(0x40)), mload(mload(0x40))); } else {
                                                                                                        if mload(mload(0x40)) {
                                                                                                            if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                                                mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                mstore(0x0168, 0x20)
                                                                                                                mstore(0x0188, 0x1d)
                                                                                                                mstore(0x01a8, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                                                if eq(0, mload(mload(0x40))) {
                                                                                                                    if eq(0, mload(mload(0x40))) { revert(0, 0); } else {
                                                                                                                        mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x0168, 0x20)
                                                                                                                        mstore(0x0188, 0x2a)
                                                                                                                        mstore(0x01a8, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                                                        mstore(0x01c8, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x84, 0x20)
                                                                                                                        mstore(0xa4, 0x21)
                                                                                                                        mstore(0xc4, 0x45524332303a206275726e2066726f6d20746865207a65726f20616464726573)
                                                                                                                        mstore(0xe4, 0x7300000000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x84, 0x20)
                                                                                                                        mstore(0xa4, 0x0b)
                                                                                                                        mstore(0xc4, 0x616d6f756e742069732030000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x84, 0x20)
                                                                                                                        mstore(0xa4, 0x0b)
                                                                                                                        mstore(0xc4, 0x6e6f20636f2d746f6b656e000000000000000000000000000000000000000000)
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    balanceOf(address arg0) public view returns (uint256)
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            */
            case 0x70a08231 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x20)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, calldataload(0x04)))
                        mstore(0x20, 0)
                        mstore(0x80, sload(sha3(0, 0x40)))
                        return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
                    }
                }
            }
            
            /*
            * @custom:signature    deposit(uint256 arg0) public payable
            * @param                arg0 ["uint256", "bytes32", "int256"]
            */
            case 0xb6b55f25 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x20)) {
                    if and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)) {
                        mstore(0x80, 0x70a0823100000000000000000000000000000000000000000000000000000000)
                        mstore(0x84, address())
                        if iszero(iszero(extcodesize(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))))) { revert(0, 0); } else {
                            staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20)
                            if iszero(iszero(staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20))) { revert(0, returndatasize()); } else {
                                returndatacopy(0, 0, returndatasize())
                                mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x1f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                if iszero(slt(sub(add(mload(0x40), returndatasize()), mload(0x40)), 0x20)) {
                                    mstore(0xc4, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0xe4, and(address(), 0xffffffffffffffffffffffffffffffffffffffff))
                                    mstore(0x0104, calldataload(0x04))
                                    mstore(0xa0, add(sub(add(0x84, mload(0x40)), mload(0x40)), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))
                                    mstore(0x40, add(0x84, mload(0x40)))
                                    mstore(0xc0, or(0x23b872dd00000000000000000000000000000000000000000000000000000000, and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff, mload(add(mload(0x40), 0x20)))))
                                    mstore(0x40, add(0x40, mload(0x40)))
                                    mstore(0x0124, 0x20)
                                    mstore(0x0144, 0x5361666545524332303a206c6f772d6c6576656c2063616c6c206661696c6564)
                                    if iszero(lt(selfbalance(), 0)) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                        mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                        mstore(0x0168, 0x20)
                                        mstore(0x0188, 0x26)
                                        mstore(0x01a8, 0x416464726573733a20696e73756666696369656e742062616c616e636520666f)
                                        mstore(0x01c8, 0x722063616c6c0000000000000000000000000000000000000000000000000000)
                                        if iszero(lt(0, mload(mload(0x40)))) {
                                            if iszero(gt(0, mload(mload(0x40)))) {
                                                mstore(0x01c8, 0)
                                                call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)
                                                if eq(returndatasize(), 0) {
                                                    if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                        if iszero(mload(0x60)) { revert(0x80, mload(0x60)); } else {
                                                            mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                            mstore(0x0168, 0x20)
                                                            mstore(0x0188, mload(mload(0x40)))
                                                            if iszero(lt(0, mload(mload(0x40)))) {
                                                                if iszero(gt(0, mload(mload(0x40)))) { revert(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), add(0x04, mload(0x40)))), mload(0x40))); } else {
                                                                    mstore(0x01c8, 0)
                                                                    mstore(0x01a8, mload(add(0, add(mload(0x40), 0x20))))
                                                                    if iszero(lt(0x20, mload(mload(0x40)))) {
                                                                    }
                                                                    if mload(0x60) {
                                                                        if eq(0, mload(0x60)) {
                                                                            if iszero(slt(sub(add(0x80, mload(0x60)), 0x80), 0x20)) {
                                                                                if eq(mload(0x80), iszero(iszero(mload(0x80)))) {
                                                                                    if mload(0x80) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                                                                        mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                        mstore(0x0168, 0x20)
                                                                                        mstore(0x0188, 0x2a)
                                                                                        mstore(0x01a8, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                        mstore(0x01c8, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                        mstore(0x0164, 0x70a0823100000000000000000000000000000000000000000000000000000000)
                                                                                        mstore(0x0168, address())
                                                                                        if iszero(iszero(extcodesize(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))))) { revert(0, 0); } else {
                                                                                            staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20)
                                                                                            if iszero(iszero(staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20))) { revert(0, returndatasize()); } else {
                                                                                                returndatacopy(0, 0, returndatasize())
                                                                                                mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x1f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                                                                                if iszero(slt(sub(add(mload(0x40), returndatasize()), mload(0x40)), 0x20)) {
                                                                                                    if gt(mload(mload(0x40)), mload(mload(0x40))) {
                                                                                                        if iszero(lt(mload(mload(0x40)), mload(mload(0x40)))) {
                                                                                                            mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                                                                                                            mstore(0x04, 0x11)
                                                                                                            if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                                                                                                                if iszero(gt(sload(0x02), not(sub(mload(mload(0x40)), mload(mload(0x40)))))) { revert(0, 0); } else {
                                                                                                                    mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x04, 0x11)
                                                                                                                    sstore(0x02, add(sload(0x02), sub(mload(mload(0x40)), mload(mload(0x40)))))
                                                                                                                    mstore(0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                                                                                                    mstore(0x20, 0)
                                                                                                                    sstore(sha3(0, 0x40), add(sub(mload(mload(0x40)), mload(mload(0x40))), sload(sha3(0, 0x40))))
                                                                                                                    mstore(0x0184, sub(mload(mload(0x40)), mload(mload(0x40))))
                                                                                                                    log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, 0, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                                                                                                    mstore(0x0184, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x0188, 0x20)
                                                                                                                    mstore(0x01a8, 0x1f)
                                                                                                                    mstore(0x01c8, 0x45524332303a206d696e7420746f20746865207a65726f206164647265737300)
                                                                                                                    mstore(0x0184, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                    mstore(0x0188, 0x20)
                                                                                                                    mstore(0x01a8, 0x0f)
                                                                                                                    mstore(0x01c8, 0x696e76616c69642062616c616e63650000000000000000000000000000000000)
                                                                                                                    if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                                                        mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x0168, 0x20)
                                                                                                                        mstore(0x0188, 0x1d)
                                                                                                                        mstore(0x01a8, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                                                        mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x3f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                                                                                                        mstore(0x0164, returndatasize())
                                                                                                                        returndatacopy(add(mload(0x40), 0x20), 0, returndatasize())
                                                                                                                        if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                                                                                            if iszero(mload(mload(0x40))) { revert(add(0x20, mload(0x40)), mload(mload(0x40))); } else {
                                                                                                                                if mload(mload(0x40)) {
                                                                                                                                    if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                                                                        mstore(0x01a4, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                                        mstore(0x01a8, 0x20)
                                                                                                                                        mstore(0x01c8, 0x1d)
                                                                                                                                        mstore(0x01e8, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                                                                        if eq(0, mload(mload(0x40))) {
                                                                                                                                            if eq(0, mload(mload(0x40))) {
                                                                                                                                                mstore(0x01a4, 0x70a0823100000000000000000000000000000000000000000000000000000000)
                                                                                                                                                mstore(0x01a8, address())
                                                                                                                                                if iszero(iszero(extcodesize(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))))) { revert(0, 0); } else {
                                                                                                                                                    staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20)
                                                                                                                                                    if iszero(iszero(staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20))) { revert(0, 0); } else {
                                                                                                                                                        returndatacopy(0, 0, returndatasize())
                                                                                                                                                        mstore(0x01a4, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                                                        mstore(0x01a8, 0x20)
                                                                                                                                                        mstore(0x01c8, 0x2a)
                                                                                                                                                        mstore(0x01e8, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                                                                                        mstore(0x0208, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                                                                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                                                        mstore(0x84, 0x20)
                                                                                                                                                        mstore(0xa4, 0x0b)
                                                                                                                                                        mstore(0xc4, 0x6e6f20636f2d746f6b656e000000000000000000000000000000000000000000)
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    decimals() public view returns (bool)
            */
            case 0x313ce567 {
                mstore(0x80, and(and(0xff, div(sload(0x06), 0x010000000000000000000000000000000000000000)), 0xff))
                return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
            }
            
            /*
            * @custom:signature    transferMintership(address arg0) public payable
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            */
            case 0xcf86a95a {
                if iszero(slt(sub(calldatasize(), 0x04), 0x20)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        if eq(caller(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x06))) { revert(0, 0); } else {
                            mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                            mstore(0x84, 0x20)
                            mstore(0xa4, 0x0e)
                            mstore(0xc4, 0x6e6f7420746865206d696e746572000000000000000000000000000000000000)
                            sstore(0x06, or(and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff), and(0xffffffffffffffffffffffff0000000000000000000000000000000000000000, sload(0x06))))
                            log2(mload(0x40), 0, 0x726b590ef91a8c76ad05bbe91a57ef84605276528f49cd47d787f558a4e755b6, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    totalSupply() public view returns (uint256)
            */
            case 0x18160ddd {
                mstore(0x80, sload(0x02))
                return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
            }
            
            /*
            * @custom:signature    symbol() public view returns (string memory)
            */
            case 0x95d89b41 {
                if and(sload(0x04), 0x01) {
                    if iszero(eq(and(sload(0x04), 0x01), lt(shr(0x01, sload(0x04)), 0x20))) {
                        mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                        mstore(0x04, 0x22)
                        mstore(0x40, add(mload(0x40), add(0x20, mul(div(add(0x1f, shr(0x01, sload(0x04))), 0x20), 0x20))))
                        mstore(0x80, shr(0x01, sload(0x04)))
                        if and(sload(0x04), 0x01) {
                            if iszero(eq(and(sload(0x04), 0x01), lt(shr(0x01, sload(0x04)), 0x20))) {
                                mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                                mstore(0x04, 0x22)
                                if iszero(shr(0x01, sload(0x04))) {
                                    if lt(0x1f, shr(0x01, sload(0x04))) {
                                        mstore(0, 0x04)
                                        mstore(0xa0, sload(sha3(0, 0x20)))
                                        if gt(add(add(0x20, mload(0x40)), shr(0x01, sload(0x04))), add(0x20, add(0x20, mload(0x40)))) {
                                            mstore(0xa0, 0x20)
                                            mstore(0xc0, mload(mload(0x40)))
                                            if iszero(lt(0, mload(mload(0x40)))) {
                                                if iszero(gt(0, mload(mload(0x40)))) {
                                                    mstore(0xe0, 0)
                                                    return(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), mload(0x40))), mload(0x40)))
                                                    return(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), mload(0x40))), mload(0x40)))
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    mint(address arg0, uint256 arg1) public payable returns (bool)
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0x40c10f19 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        if eq(caller(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x06))) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                            mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                            mstore(0x84, 0x20)
                            mstore(0xa4, 0x0e)
                            mstore(0xc4, 0x6e6f7420746865206d696e746572000000000000000000000000000000000000)
                            if calldataload(0x24) {
                                if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) {
                                    if iszero(gt(sload(0x02), not(calldataload(0x24)))) { revert(0, 0); } else {
                                        mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                                        mstore(0x04, 0x11)
                                        sstore(0x02, add(sload(0x02), calldataload(0x24)))
                                        mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                        mstore(0x20, 0)
                                        sstore(sha3(0, 0x40), add(calldataload(0x24), sload(sha3(0, 0x40))))
                                        mstore(0x80, calldataload(0x24))
                                        log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, 0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                        mstore(0x80, iszero(iszero(0x01)))
                                        return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                        mstore(0x84, 0x20)
                                        mstore(0xa4, 0x1f)
                                        mstore(0xc4, 0x45524332303a206d696e7420746f20746865207a65726f206164647265737300)
                                        mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                        mstore(0x84, 0x20)
                                        mstore(0xa4, 0x0b)
                                        mstore(0xc4, 0x616d6f756e742069732030000000000000000000000000000000000000000000)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    Unresolved_dd62ed3e(address arg0) public pure
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            */
            case 0xdd62ed3e {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                    }
                }
            }
            
            /*
            * @custom:signature    depositTo(address arg0, uint256 arg1) public payable
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0xffaad6a5 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        if and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)) {
                            mstore(0x80, 0x70a0823100000000000000000000000000000000000000000000000000000000)
                            mstore(0x84, address())
                            if iszero(iszero(extcodesize(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))))) { revert(0, 0); } else {
                                staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20)
                                if iszero(iszero(staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20))) { revert(0, returndatasize()); } else {
                                    returndatacopy(0, 0, returndatasize())
                                    mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x1f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                    if iszero(slt(sub(add(mload(0x40), returndatasize()), mload(0x40)), 0x20)) {
                                        mstore(0xc4, and(caller(), 0xffffffffffffffffffffffffffffffffffffffff))
                                        mstore(0xe4, and(address(), 0xffffffffffffffffffffffffffffffffffffffff))
                                        mstore(0x0104, calldataload(0x24))
                                        mstore(0xa0, add(sub(add(0x84, mload(0x40)), mload(0x40)), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))
                                        mstore(0x40, add(0x84, mload(0x40)))
                                        mstore(0xc0, or(0x23b872dd00000000000000000000000000000000000000000000000000000000, and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff, mload(add(mload(0x40), 0x20)))))
                                        mstore(0x40, add(0x40, mload(0x40)))
                                        mstore(0x0124, 0x20)
                                        mstore(0x0144, 0x5361666545524332303a206c6f772d6c6576656c2063616c6c206661696c6564)
                                        if iszero(lt(selfbalance(), 0)) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                            mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                            mstore(0x0168, 0x20)
                                            mstore(0x0188, 0x26)
                                            mstore(0x01a8, 0x416464726573733a20696e73756666696369656e742062616c616e636520666f)
                                            mstore(0x01c8, 0x722063616c6c0000000000000000000000000000000000000000000000000000)
                                            if iszero(lt(0, mload(mload(0x40)))) {
                                                if iszero(gt(0, mload(mload(0x40)))) {
                                                    mstore(0x01c8, 0)
                                                    call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)
                                                    if eq(returndatasize(), 0) {
                                                        if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                            if iszero(mload(0x60)) { revert(0x80, mload(0x60)); } else {
                                                                mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                mstore(0x0168, 0x20)
                                                                mstore(0x0188, mload(mload(0x40)))
                                                                if iszero(lt(0, mload(mload(0x40)))) {
                                                                    if iszero(gt(0, mload(mload(0x40)))) { revert(mload(0x40), sub(add(0x40, add(and(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, add(0x1f, mload(mload(0x40)))), add(0x04, mload(0x40)))), mload(0x40))); } else {
                                                                        mstore(0x01c8, 0)
                                                                        mstore(0x01a8, mload(add(0, add(mload(0x40), 0x20))))
                                                                        if iszero(lt(0x20, mload(mload(0x40)))) {
                                                                        }
                                                                        if mload(0x60) {
                                                                            if eq(0, mload(0x60)) {
                                                                                if iszero(slt(sub(add(0x80, mload(0x60)), 0x80), 0x20)) {
                                                                                    if eq(mload(0x80), iszero(iszero(mload(0x80)))) {
                                                                                        if mload(0x80) { revert(mload(0x40), sub(add(0x84, mload(0x40)), mload(0x40))); } else {
                                                                                            mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                            mstore(0x0168, 0x20)
                                                                                            mstore(0x0188, 0x2a)
                                                                                            mstore(0x01a8, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                            mstore(0x01c8, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                            mstore(0x0164, 0x70a0823100000000000000000000000000000000000000000000000000000000)
                                                                                            mstore(0x0168, address())
                                                                                            if iszero(iszero(extcodesize(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))))) { revert(0, 0); } else {
                                                                                                staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20)
                                                                                                if iszero(iszero(staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20))) { revert(0, returndatasize()); } else {
                                                                                                    returndatacopy(0, 0, returndatasize())
                                                                                                    mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x1f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                                                                                    if iszero(slt(sub(add(mload(0x40), returndatasize()), mload(0x40)), 0x20)) {
                                                                                                        if gt(mload(mload(0x40)), mload(mload(0x40))) {
                                                                                                            if iszero(lt(mload(mload(0x40)), mload(mload(0x40)))) {
                                                                                                                mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                                                                                                                mstore(0x04, 0x11)
                                                                                                                if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) {
                                                                                                                    if iszero(gt(sload(0x02), not(sub(mload(mload(0x40)), mload(mload(0x40)))))) { revert(0, 0); } else {
                                                                                                                        mstore(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x04, 0x11)
                                                                                                                        sstore(0x02, add(sload(0x02), sub(mload(mload(0x40)), mload(mload(0x40)))))
                                                                                                                        mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                                                                                                        mstore(0x20, 0)
                                                                                                                        sstore(sha3(0, 0x40), add(sub(mload(mload(0x40)), mload(mload(0x40))), sload(sha3(0, 0x40))))
                                                                                                                        mstore(0x0184, sub(mload(mload(0x40)), mload(mload(0x40))))
                                                                                                                        log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, 0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                                                                                                        mstore(0x0184, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x0188, 0x20)
                                                                                                                        mstore(0x01a8, 0x1f)
                                                                                                                        mstore(0x01c8, 0x45524332303a206d696e7420746f20746865207a65726f206164647265737300)
                                                                                                                        mstore(0x0184, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                        mstore(0x0188, 0x20)
                                                                                                                        mstore(0x01a8, 0x0f)
                                                                                                                        mstore(0x01c8, 0x696e76616c69642062616c616e63650000000000000000000000000000000000)
                                                                                                                        if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                                                            mstore(0x0164, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                            mstore(0x0168, 0x20)
                                                                                                                            mstore(0x0188, 0x1d)
                                                                                                                            mstore(0x01a8, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                                                            mstore(0x40, add(mload(0x40), and(add(returndatasize(), 0x3f), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)))
                                                                                                                            mstore(0x0164, returndatasize())
                                                                                                                            returndatacopy(add(mload(0x40), 0x20), 0, returndatasize())
                                                                                                                            if iszero(call(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)))), 0, mload(0x40), sub(add(mload(mload(0x40)), mload(0x40)), mload(0x40)), mload(0x40), 0)) {
                                                                                                                                if iszero(mload(mload(0x40))) { revert(add(0x20, mload(0x40)), mload(mload(0x40))); } else {
                                                                                                                                    if mload(mload(0x40)) {
                                                                                                                                        if extcodesize(and(and(0xffffffffffffffffffffffffffffffffffffffff, and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(mload(0x40), sub(add(0x64, mload(0x40)), mload(0x40))); } else {
                                                                                                                                            mstore(0x01a4, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                                            mstore(0x01a8, 0x20)
                                                                                                                                            mstore(0x01c8, 0x1d)
                                                                                                                                            mstore(0x01e8, 0x416464726573733a2063616c6c20746f206e6f6e2d636f6e7472616374000000)
                                                                                                                                            if eq(0, mload(mload(0x40))) {
                                                                                                                                                if eq(0, mload(mload(0x40))) {
                                                                                                                                                    mstore(0x01a4, 0x70a0823100000000000000000000000000000000000000000000000000000000)
                                                                                                                                                    mstore(0x01a8, address())
                                                                                                                                                    if iszero(iszero(extcodesize(and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05))))) { revert(0, 0); } else {
                                                                                                                                                        staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20)
                                                                                                                                                        if iszero(iszero(staticcall(gas(), and(0xffffffffffffffffffffffffffffffffffffffff, sload(0x05)), mload(0x40), sub(add(0x24, mload(0x40)), mload(0x40)), mload(0x40), 0x20))) { revert(0, 0); } else {
                                                                                                                                                            returndatacopy(0, 0, returndatasize())
                                                                                                                                                            mstore(0x01a4, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                                                            mstore(0x01a8, 0x20)
                                                                                                                                                            mstore(0x01c8, 0x2a)
                                                                                                                                                            mstore(0x01e8, 0x5361666545524332303a204552433230206f7065726174696f6e20646964206e)
                                                                                                                                                            mstore(0x0208, 0x6f74207375636365656400000000000000000000000000000000000000000000)
                                                                                                                                                            mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                                                                                                                                            mstore(0x84, 0x20)
                                                                                                                                                            mstore(0xa4, 0x0b)
                                                                                                                                                            mstore(0xc4, 0x6e6f20636f2d746f6b656e000000000000000000000000000000000000000000)
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            /*
            * @custom:signature    approve(address arg0, uint256 arg1) public payable returns (bool)
            * @param                arg0 ["address", "uint160", "bytes20", "int160"]
            * @param                arg1 ["uint256", "bytes32", "int256"]
            */
            case 0x095ea7b3 {
                if iszero(slt(sub(calldatasize(), 0x04), 0x40)) {
                    if eq(calldataload(0x04), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff)) { revert(0, 0); } else {
                        if and(caller(), 0xffffffffffffffffffffffffffffffffffffffff) {
                            if and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff) { revert(0, 0); } else {
                                mstore(0, and(0xffffffffffffffffffffffffffffffffffffffff, caller()))
                                mstore(0x20, 0x01)
                                mstore(0, and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                mstore(0x20, sha3(0, 0x40))
                                sstore(sha3(0, 0x40), calldataload(0x24))
                                mstore(0x80, calldataload(0x24))
                                log3(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)), 0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925, and(0xffffffffffffffffffffffffffffffffffffffff, caller()), and(calldataload(0x04), 0xffffffffffffffffffffffffffffffffffffffff))
                                mstore(0x80, iszero(iszero(0x01)))
                                return(mload(0x40), sub(add(0x20, mload(0x40)), mload(0x40)))
                                mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                mstore(0x84, 0x20)
                                mstore(0xa4, 0x22)
                                mstore(0xc4, 0x45524332303a20617070726f766520746f20746865207a65726f206164647265)
                                mstore(0xe4, 0x7373000000000000000000000000000000000000000000000000000000000000)
                                mstore(0x80, 0x08c379a000000000000000000000000000000000000000000000000000000000)
                                mstore(0x84, 0x20)
                                mstore(0xa4, 0x24)
                                mstore(0xc4, 0x45524332303a20617070726f76652066726f6d20746865207a65726f20616464)
                                mstore(0xe4, 0x7265737300000000000000000000000000000000000000000000000000000000)
                            }
                        }
                    }
                }
            }
            default { revert(0, 0) }
        }
    }
}