// Sources flattened with hardhat v2.29.2 https://hardhat.org

// SPDX-License-Identifier: MIT

// File @openzeppelin/contracts/utils/introspection/IERC165.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.4.0) (utils/introspection/IERC165.sol)

pragma solidity >=0.4.16;

/**
 * @dev Interface of the ERC-165 standard, as defined in the
 * https://eips.ethereum.org/EIPS/eip-165[ERC].
 *
 * Implementers can declare support of contract interfaces, which can then be
 * queried by others ({ERC165Checker}).
 *
 * For an implementation, see {ERC165}.
 */
interface IERC165 {
    /**
     * @dev Returns true if this contract implements the interface defined by
     * `interfaceId`. See the corresponding
     * https://eips.ethereum.org/EIPS/eip-165#how-interfaces-are-identified[ERC section]
     * to learn more about how these ids are created.
     *
     * This function call must use less than 30 000 gas.
     */
    function supportsInterface(bytes4 interfaceId) external view returns (bool);
}


// File @openzeppelin/contracts/interfaces/IERC165.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.4.0) (interfaces/IERC165.sol)

pragma solidity >=0.4.16;


// File @openzeppelin/contracts/token/ERC20/IERC20.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.4.0) (token/ERC20/IERC20.sol)

pragma solidity >=0.4.16;

/**
 * @dev Interface of the ERC-20 standard as defined in the ERC.
 */
interface IERC20 {
    /**
     * @dev Emitted when `value` tokens are moved from one account (`from`) to
     * another (`to`).
     *
     * Note that `value` may be zero.
     */
    event Transfer(address indexed from, address indexed to, uint256 value);

    /**
     * @dev Emitted when the allowance of a `spender` for an `owner` is set by
     * a call to {approve}. `value` is the new allowance.
     */
    event Approval(address indexed owner, address indexed spender, uint256 value);

    /**
     * @dev Returns the value of tokens in existence.
     */
    function totalSupply() external view returns (uint256);

    /**
     * @dev Returns the value of tokens owned by `account`.
     */
    function balanceOf(address account) external view returns (uint256);

    /**
     * @dev Moves a `value` amount of tokens from the caller's account to `to`.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transfer(address to, uint256 value) external returns (bool);

    /**
     * @dev Returns the remaining number of tokens that `spender` will be
     * allowed to spend on behalf of `owner` through {transferFrom}. This is
     * zero by default.
     *
     * This value changes when {approve} or {transferFrom} are called.
     */
    function allowance(address owner, address spender) external view returns (uint256);

    /**
     * @dev Sets a `value` amount of tokens as the allowance of `spender` over the
     * caller's tokens.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * IMPORTANT: Beware that changing an allowance with this method brings the risk
     * that someone may use both the old and the new allowance by unfortunate
     * transaction ordering. One possible solution to mitigate this race
     * condition is to first reduce the spender's allowance to 0 and set the
     * desired value afterwards:
     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729
     *
     * Emits an {Approval} event.
     */
    function approve(address spender, uint256 value) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to` using the
     * allowance mechanism. `value` is then deducted from the caller's
     * allowance.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transferFrom(address from, address to, uint256 value) external returns (bool);
}


// File @openzeppelin/contracts/interfaces/IERC20.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.4.0) (interfaces/IERC20.sol)

pragma solidity >=0.4.16;


// File @openzeppelin/contracts/interfaces/IERC1363.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.4.0) (interfaces/IERC1363.sol)

pragma solidity >=0.6.2;


/**
 * @title IERC1363
 * @dev Interface of the ERC-1363 standard as defined in the https://eips.ethereum.org/EIPS/eip-1363[ERC-1363].
 *
 * Defines an extension interface for ERC-20 tokens that supports executing code on a recipient contract
 * after `transfer` or `transferFrom`, or code on a spender contract after `approve`, in a single transaction.
 */
interface IERC1363 is IERC20, IERC165 {
    /*
     * Note: the ERC-165 identifier for this interface is 0xb0202a11.
     * 0xb0202a11 ===
     *   bytes4(keccak256('transferAndCall(address,uint256)')) ^
     *   bytes4(keccak256('transferAndCall(address,uint256,bytes)')) ^
     *   bytes4(keccak256('transferFromAndCall(address,address,uint256)')) ^
     *   bytes4(keccak256('transferFromAndCall(address,address,uint256,bytes)')) ^
     *   bytes4(keccak256('approveAndCall(address,uint256)')) ^
     *   bytes4(keccak256('approveAndCall(address,uint256,bytes)'))
     */

    /**
     * @dev Moves a `value` amount of tokens from the caller's account to `to`
     * and then calls {IERC1363Receiver-onTransferReceived} on `to`.
     * @param to The address which you want to transfer to.
     * @param value The amount of tokens to be transferred.
     * @return A boolean value indicating whether the operation succeeded unless throwing.
     */
    function transferAndCall(address to, uint256 value) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from the caller's account to `to`
     * and then calls {IERC1363Receiver-onTransferReceived} on `to`.
     * @param to The address which you want to transfer to.
     * @param value The amount of tokens to be transferred.
     * @param data Additional data with no specified format, sent in call to `to`.
     * @return A boolean value indicating whether the operation succeeded unless throwing.
     */
    function transferAndCall(address to, uint256 value, bytes calldata data) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to` using the allowance mechanism
     * and then calls {IERC1363Receiver-onTransferReceived} on `to`.
     * @param from The address which you want to send tokens from.
     * @param to The address which you want to transfer to.
     * @param value The amount of tokens to be transferred.
     * @return A boolean value indicating whether the operation succeeded unless throwing.
     */
    function transferFromAndCall(address from, address to, uint256 value) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to` using the allowance mechanism
     * and then calls {IERC1363Receiver-onTransferReceived} on `to`.
     * @param from The address which you want to send tokens from.
     * @param to The address which you want to transfer to.
     * @param value The amount of tokens to be transferred.
     * @param data Additional data with no specified format, sent in call to `to`.
     * @return A boolean value indicating whether the operation succeeded unless throwing.
     */
    function transferFromAndCall(address from, address to, uint256 value, bytes calldata data) external returns (bool);

    /**
     * @dev Sets a `value` amount of tokens as the allowance of `spender` over the
     * caller's tokens and then calls {IERC1363Spender-onApprovalReceived} on `spender`.
     * @param spender The address which will spend the funds.
     * @param value The amount of tokens to be spent.
     * @return A boolean value indicating whether the operation succeeded unless throwing.
     */
    function approveAndCall(address spender, uint256 value) external returns (bool);

    /**
     * @dev Sets a `value` amount of tokens as the allowance of `spender` over the
     * caller's tokens and then calls {IERC1363Spender-onApprovalReceived} on `spender`.
     * @param spender The address which will spend the funds.
     * @param value The amount of tokens to be spent.
     * @param data Additional data with no specified format, sent in call to `spender`.
     * @return A boolean value indicating whether the operation succeeded unless throwing.
     */
    function approveAndCall(address spender, uint256 value, bytes calldata data) external returns (bool);
}


// File @openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.5.0) (token/ERC20/utils/SafeERC20.sol)

pragma solidity ^0.8.20;


/**
 * @title SafeERC20
 * @dev Wrappers around ERC-20 operations that throw on failure (when the token
 * contract returns false). Tokens that return no value (and instead revert or
 * throw on failure) are also supported, non-reverting calls are assumed to be
 * successful.
 * To use this library you can add a `using SafeERC20 for IERC20;` statement to your contract,
 * which allows you to call the safe operations as `token.safeTransfer(...)`, etc.
 */
library SafeERC20 {
    /**
     * @dev An operation with an ERC-20 token failed.
     */
    error SafeERC20FailedOperation(address token);

    /**
     * @dev Indicates a failed `decreaseAllowance` request.
     */
    error SafeERC20FailedDecreaseAllowance(address spender, uint256 currentAllowance, uint256 requestedDecrease);

    /**
     * @dev Transfer `value` amount of `token` from the calling contract to `to`. If `token` returns no value,
     * non-reverting calls are assumed to be successful.
     */
    function safeTransfer(IERC20 token, address to, uint256 value) internal {
        if (!_safeTransfer(token, to, value, true)) {
            revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Transfer `value` amount of `token` from `from` to `to`, spending the approval given by `from` to the
     * calling contract. If `token` returns no value, non-reverting calls are assumed to be successful.
     */
    function safeTransferFrom(IERC20 token, address from, address to, uint256 value) internal {
        if (!_safeTransferFrom(token, from, to, value, true)) {
            revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Variant of {safeTransfer} that returns a bool instead of reverting if the operation is not successful.
     */
    function trySafeTransfer(IERC20 token, address to, uint256 value) internal returns (bool) {
        return _safeTransfer(token, to, value, false);
    }

    /**
     * @dev Variant of {safeTransferFrom} that returns a bool instead of reverting if the operation is not successful.
     */
    function trySafeTransferFrom(IERC20 token, address from, address to, uint256 value) internal returns (bool) {
        return _safeTransferFrom(token, from, to, value, false);
    }

    /**
     * @dev Increase the calling contract's allowance toward `spender` by `value`. If `token` returns no value,
     * non-reverting calls are assumed to be successful.
     *
     * IMPORTANT: If the token implements ERC-7674 (ERC-20 with temporary allowance), and if the "client"
     * smart contract uses ERC-7674 to set temporary allowances, then the "client" smart contract should avoid using
     * this function. Performing a {safeIncreaseAllowance} or {safeDecreaseAllowance} operation on a token contract
     * that has a non-zero temporary allowance (for that particular owner-spender) will result in unexpected behavior.
     */
    function safeIncreaseAllowance(IERC20 token, address spender, uint256 value) internal {
        uint256 oldAllowance = token.allowance(address(this), spender);
        forceApprove(token, spender, oldAllowance + value);
    }

    /**
     * @dev Decrease the calling contract's allowance toward `spender` by `requestedDecrease`. If `token` returns no
     * value, non-reverting calls are assumed to be successful.
     *
     * IMPORTANT: If the token implements ERC-7674 (ERC-20 with temporary allowance), and if the "client"
     * smart contract uses ERC-7674 to set temporary allowances, then the "client" smart contract should avoid using
     * this function. Performing a {safeIncreaseAllowance} or {safeDecreaseAllowance} operation on a token contract
     * that has a non-zero temporary allowance (for that particular owner-spender) will result in unexpected behavior.
     */
    function safeDecreaseAllowance(IERC20 token, address spender, uint256 requestedDecrease) internal {
        unchecked {
            uint256 currentAllowance = token.allowance(address(this), spender);
            if (currentAllowance < requestedDecrease) {
                revert SafeERC20FailedDecreaseAllowance(spender, currentAllowance, requestedDecrease);
            }
            forceApprove(token, spender, currentAllowance - requestedDecrease);
        }
    }

    /**
     * @dev Set the calling contract's allowance toward `spender` to `value`. If `token` returns no value,
     * non-reverting calls are assumed to be successful. Meant to be used with tokens that require the approval
     * to be set to zero before setting it to a non-zero value, such as USDT.
     *
     * NOTE: If the token implements ERC-7674, this function will not modify any temporary allowance. This function
     * only sets the "standard" allowance. Any temporary allowance will remain active, in addition to the value being
     * set here.
     */
    function forceApprove(IERC20 token, address spender, uint256 value) internal {
        if (!_safeApprove(token, spender, value, false)) {
            if (!_safeApprove(token, spender, 0, true)) revert SafeERC20FailedOperation(address(token));
            if (!_safeApprove(token, spender, value, true)) revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Performs an {ERC1363} transferAndCall, with a fallback to the simple {ERC20} transfer if the target has no
     * code. This can be used to implement an {ERC721}-like safe transfer that relies on {ERC1363} checks when
     * targeting contracts.
     *
     * Reverts if the returned value is other than `true`.
     */
    function transferAndCallRelaxed(IERC1363 token, address to, uint256 value, bytes memory data) internal {
        if (to.code.length == 0) {
            safeTransfer(token, to, value);
        } else if (!token.transferAndCall(to, value, data)) {
            revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Performs an {ERC1363} transferFromAndCall, with a fallback to the simple {ERC20} transferFrom if the target
     * has no code. This can be used to implement an {ERC721}-like safe transfer that relies on {ERC1363} checks when
     * targeting contracts.
     *
     * Reverts if the returned value is other than `true`.
     */
    function transferFromAndCallRelaxed(
        IERC1363 token,
        address from,
        address to,
        uint256 value,
        bytes memory data
    ) internal {
        if (to.code.length == 0) {
            safeTransferFrom(token, from, to, value);
        } else if (!token.transferFromAndCall(from, to, value, data)) {
            revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Performs an {ERC1363} approveAndCall, with a fallback to the simple {ERC20} approve if the target has no
     * code. This can be used to implement an {ERC721}-like safe transfer that rely on {ERC1363} checks when
     * targeting contracts.
     *
     * NOTE: When the recipient address (`to`) has no code (i.e. is an EOA), this function behaves as {forceApprove}.
     * Oppositely, when the recipient address (`to`) has code, this function only attempts to call {ERC1363-approveAndCall}
     * once without retrying, and relies on the returned value to be true.
     *
     * Reverts if the returned value is other than `true`.
     */
    function approveAndCallRelaxed(IERC1363 token, address to, uint256 value, bytes memory data) internal {
        if (to.code.length == 0) {
            forceApprove(token, to, value);
        } else if (!token.approveAndCall(to, value, data)) {
            revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Imitates a Solidity `token.transfer(to, value)` call, relaxing the requirement on the return value: the
     * return value is optional (but if data is returned, it must not be false).
     *
     * @param token The token targeted by the call.
     * @param to The recipient of the tokens
     * @param value The amount of token to transfer
     * @param bubble Behavior switch if the transfer call reverts: bubble the revert reason or return a false boolean.
     */
    function _safeTransfer(IERC20 token, address to, uint256 value, bool bubble) private returns (bool success) {
        bytes4 selector = IERC20.transfer.selector;

        assembly ("memory-safe") {
            let fmp := mload(0x40)
            mstore(0x00, selector)
            mstore(0x04, and(to, shr(96, not(0))))
            mstore(0x24, value)
            success := call(gas(), token, 0, 0x00, 0x44, 0x00, 0x20)
            // if call success and return is true, all is good.
            // otherwise (not success or return is not true), we need to perform further checks
            if iszero(and(success, eq(mload(0x00), 1))) {
                // if the call was a failure and bubble is enabled, bubble the error
                if and(iszero(success), bubble) {
                    returndatacopy(fmp, 0x00, returndatasize())
                    revert(fmp, returndatasize())
                }
                // if the return value is not true, then the call is only successful if:
                // - the token address has code
                // - the returndata is empty
                success := and(success, and(iszero(returndatasize()), gt(extcodesize(token), 0)))
            }
            mstore(0x40, fmp)
        }
    }

    /**
     * @dev Imitates a Solidity `token.transferFrom(from, to, value)` call, relaxing the requirement on the return
     * value: the return value is optional (but if data is returned, it must not be false).
     *
     * @param token The token targeted by the call.
     * @param from The sender of the tokens
     * @param to The recipient of the tokens
     * @param value The amount of token to transfer
     * @param bubble Behavior switch if the transfer call reverts: bubble the revert reason or return a false boolean.
     */
    function _safeTransferFrom(
        IERC20 token,
        address from,
        address to,
        uint256 value,
        bool bubble
    ) private returns (bool success) {
        bytes4 selector = IERC20.transferFrom.selector;

        assembly ("memory-safe") {
            let fmp := mload(0x40)
            mstore(0x00, selector)
            mstore(0x04, and(from, shr(96, not(0))))
            mstore(0x24, and(to, shr(96, not(0))))
            mstore(0x44, value)
            success := call(gas(), token, 0, 0x00, 0x64, 0x00, 0x20)
            // if call success and return is true, all is good.
            // otherwise (not success or return is not true), we need to perform further checks
            if iszero(and(success, eq(mload(0x00), 1))) {
                // if the call was a failure and bubble is enabled, bubble the error
                if and(iszero(success), bubble) {
                    returndatacopy(fmp, 0x00, returndatasize())
                    revert(fmp, returndatasize())
                }
                // if the return value is not true, then the call is only successful if:
                // - the token address has code
                // - the returndata is empty
                success := and(success, and(iszero(returndatasize()), gt(extcodesize(token), 0)))
            }
            mstore(0x40, fmp)
            mstore(0x60, 0)
        }
    }

    /**
     * @dev Imitates a Solidity `token.approve(spender, value)` call, relaxing the requirement on the return value:
     * the return value is optional (but if data is returned, it must not be false).
     *
     * @param token The token targeted by the call.
     * @param spender The spender of the tokens
     * @param value The amount of token to transfer
     * @param bubble Behavior switch if the transfer call reverts: bubble the revert reason or return a false boolean.
     */
    function _safeApprove(IERC20 token, address spender, uint256 value, bool bubble) private returns (bool success) {
        bytes4 selector = IERC20.approve.selector;

        assembly ("memory-safe") {
            let fmp := mload(0x40)
            mstore(0x00, selector)
            mstore(0x04, and(spender, shr(96, not(0))))
            mstore(0x24, value)
            success := call(gas(), token, 0, 0x00, 0x44, 0x00, 0x20)
            // if call success and return is true, all is good.
            // otherwise (not success or return is not true), we need to perform further checks
            if iszero(and(success, eq(mload(0x00), 1))) {
                // if the call was a failure and bubble is enabled, bubble the error
                if and(iszero(success), bubble) {
                    returndatacopy(fmp, 0x00, returndatasize())
                    revert(fmp, returndatasize())
                }
                // if the return value is not true, then the call is only successful if:
                // - the token address has code
                // - the returndata is empty
                success := and(success, and(iszero(returndatasize()), gt(extcodesize(token), 0)))
            }
            mstore(0x40, fmp)
        }
    }
}


// File @openzeppelin/contracts/utils/StorageSlot.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.1.0) (utils/StorageSlot.sol)
// This file was procedurally generated from scripts/generate/templates/StorageSlot.js.

pragma solidity ^0.8.20;

/**
 * @dev Library for reading and writing primitive types to specific storage slots.
 *
 * Storage slots are often used to avoid storage conflict when dealing with upgradeable contracts.
 * This library helps with reading and writing to such slots without the need for inline assembly.
 *
 * The functions in this library return Slot structs that contain a `value` member that can be used to read or write.
 *
 * Example usage to set ERC-1967 implementation slot:
 * ```solidity
 * contract ERC1967 {
 *     // Define the slot. Alternatively, use the SlotDerivation library to derive the slot.
 *     bytes32 internal constant _IMPLEMENTATION_SLOT = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
 *
 *     function _getImplementation() internal view returns (address) {
 *         return StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value;
 *     }
 *
 *     function _setImplementation(address newImplementation) internal {
 *         require(newImplementation.code.length > 0);
 *         StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
 *     }
 * }
 * ```
 *
 * TIP: Consider using this library along with {SlotDerivation}.
 */
library StorageSlot {
    struct AddressSlot {
        address value;
    }

    struct BooleanSlot {
        bool value;
    }

    struct Bytes32Slot {
        bytes32 value;
    }

    struct Uint256Slot {
        uint256 value;
    }

    struct Int256Slot {
        int256 value;
    }

    struct StringSlot {
        string value;
    }

    struct BytesSlot {
        bytes value;
    }

    /**
     * @dev Returns an `AddressSlot` with member `value` located at `slot`.
     */
    function getAddressSlot(bytes32 slot) internal pure returns (AddressSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `BooleanSlot` with member `value` located at `slot`.
     */
    function getBooleanSlot(bytes32 slot) internal pure returns (BooleanSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `Bytes32Slot` with member `value` located at `slot`.
     */
    function getBytes32Slot(bytes32 slot) internal pure returns (Bytes32Slot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `Uint256Slot` with member `value` located at `slot`.
     */
    function getUint256Slot(bytes32 slot) internal pure returns (Uint256Slot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `Int256Slot` with member `value` located at `slot`.
     */
    function getInt256Slot(bytes32 slot) internal pure returns (Int256Slot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns a `StringSlot` with member `value` located at `slot`.
     */
    function getStringSlot(bytes32 slot) internal pure returns (StringSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns an `StringSlot` representation of the string storage pointer `store`.
     */
    function getStringSlot(string storage store) internal pure returns (StringSlot storage r) {
        assembly ("memory-safe") {
            r.slot := store.slot
        }
    }

    /**
     * @dev Returns a `BytesSlot` with member `value` located at `slot`.
     */
    function getBytesSlot(bytes32 slot) internal pure returns (BytesSlot storage r) {
        assembly ("memory-safe") {
            r.slot := slot
        }
    }

    /**
     * @dev Returns an `BytesSlot` representation of the bytes storage pointer `store`.
     */
    function getBytesSlot(bytes storage store) internal pure returns (BytesSlot storage r) {
        assembly ("memory-safe") {
            r.slot := store.slot
        }
    }
}


// File @openzeppelin/contracts/utils/ReentrancyGuard.sol@v5.6.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.5.0) (utils/ReentrancyGuard.sol)

pragma solidity ^0.8.20;

/**
 * @dev Contract module that helps prevent reentrant calls to a function.
 *
 * Inheriting from `ReentrancyGuard` will make the {nonReentrant} modifier
 * available, which can be applied to functions to make sure there are no nested
 * (reentrant) calls to them.
 *
 * Note that because there is a single `nonReentrant` guard, functions marked as
 * `nonReentrant` may not call one another. This can be worked around by making
 * those functions `private`, and then adding `external` `nonReentrant` entry
 * points to them.
 *
 * TIP: If EIP-1153 (transient storage) is available on the chain you're deploying at,
 * consider using {ReentrancyGuardTransient} instead.
 *
 * TIP: If you would like to learn more about reentrancy and alternative ways
 * to protect against it, check out our blog post
 * https://blog.openzeppelin.com/reentrancy-after-istanbul/[Reentrancy After Istanbul].
 *
 * IMPORTANT: Deprecated. This storage-based reentrancy guard will be removed and replaced
 * by the {ReentrancyGuardTransient} variant in v6.0.
 *
 * @custom:stateless
 */
abstract contract ReentrancyGuard {
    using StorageSlot for bytes32;

    // keccak256(abi.encode(uint256(keccak256("openzeppelin.storage.ReentrancyGuard")) - 1)) & ~bytes32(uint256(0xff))
    bytes32 private constant REENTRANCY_GUARD_STORAGE =
        0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00;

    // Booleans are more expensive than uint256 or any type that takes up a full
    // word because each write operation emits an extra SLOAD to first read the
    // slot's contents, replace the bits taken up by the boolean, and then write
    // back. This is the compiler's defense against contract upgrades and
    // pointer aliasing, and it cannot be disabled.

    // The values being non-zero value makes deployment a bit more expensive,
    // but in exchange the refund on every call to nonReentrant will be lower in
    // amount. Since refunds are capped to a percentage of the total
    // transaction's gas, it is best to keep them low in cases like this one, to
    // increase the likelihood of the full refund coming into effect.
    uint256 private constant NOT_ENTERED = 1;
    uint256 private constant ENTERED = 2;

    /**
     * @dev Unauthorized reentrant call.
     */
    error ReentrancyGuardReentrantCall();

    constructor() {
        _reentrancyGuardStorageSlot().getUint256Slot().value = NOT_ENTERED;
    }

    /**
     * @dev Prevents a contract from calling itself, directly or indirectly.
     * Calling a `nonReentrant` function from another `nonReentrant`
     * function is not supported. It is possible to prevent this from happening
     * by making the `nonReentrant` function external, and making it call a
     * `private` function that does the actual work.
     */
    modifier nonReentrant() {
        _nonReentrantBefore();
        _;
        _nonReentrantAfter();
    }

    /**
     * @dev A `view` only version of {nonReentrant}. Use to block view functions
     * from being called, preventing reading from inconsistent contract state.
     *
     * CAUTION: This is a "view" modifier and does not change the reentrancy
     * status. Use it only on view functions. For payable or non-payable functions,
     * use the standard {nonReentrant} modifier instead.
     */
    modifier nonReentrantView() {
        _nonReentrantBeforeView();
        _;
    }

    function _nonReentrantBeforeView() private view {
        if (_reentrancyGuardEntered()) {
            revert ReentrancyGuardReentrantCall();
        }
    }

    function _nonReentrantBefore() private {
        // On the first call to nonReentrant, _status will be NOT_ENTERED
        _nonReentrantBeforeView();

        // Any calls to nonReentrant after this point will fail
        _reentrancyGuardStorageSlot().getUint256Slot().value = ENTERED;
    }

    function _nonReentrantAfter() private {
        // By storing the original value once again, a refund is triggered (see
        // https://eips.ethereum.org/EIPS/eip-2200)
        _reentrancyGuardStorageSlot().getUint256Slot().value = NOT_ENTERED;
    }

    /**
     * @dev Returns true if the reentrancy guard is currently set to "entered", which indicates there is a
     * `nonReentrant` function in the call stack.
     */
    function _reentrancyGuardEntered() internal view returns (bool) {
        return _reentrancyGuardStorageSlot().getUint256Slot().value == ENTERED;
    }

    function _reentrancyGuardStorageSlot() internal pure virtual returns (bytes32) {
        return REENTRANCY_GUARD_STORAGE;
    }
}


// File contracts/ICrossVm.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.24;

/// @title ICrossVm — QoreChain CrossVM Bridge precompile (0x0901).
/// @notice Source of truth: the official QoreChain documentation —
///         "Multi-VM (cross-VM calls)" (docs.qorechain.io/rollups/multi-vm)
///         and "Cross-VM Interoperability"
///         (docs.qorechain.io/developer-guide/cross-vm-interoperability),
///         cross-checked against the chain parameters read live from Diana.
///
///         The node decodes exactly ONE function on this precompile:
///
///             executeCrossVMCall(uint8 targetVM, string targetContract, bytes payload)
///
///         function selector 0x3c11078c.
///
/// @dev WARNING — historical trap: `@qorechain/rdk` 0.5.0 and earlier (and the
///      `CrossVmCaller.sol` starter shipped with those releases) encoded
///      `executeCrossVMCall(string,bytes)` — a DIFFERENT selector that never
///      reaches the precompile. RDK 0.6.0+ encodes the 3-argument form below,
///      which is what the node decodes. Do not "simplify" this signature.
///
///      Behaviour on Diana (chain v3.2.5 semantics; the testnet runs v3.2.8):
///      - `targetVM` 1 = QoreChain Native (CosmWasm) — the ONLY supported
///        target. EVM-to-EVM through the bridge is refused.
///      - `payload` is the target contract's execute message as UTF-8 JSON
///        bytes, e.g. a CW20 transfer:
///        {"transfer":{"recipient":"qor1...","amount":"100"}}
///      - Only governance-allowlisted Native targets are reachable (chain
///        parameter `bridge_allowed_targets`, entries `<vm>:<contract>`).
///        Refusals REVERT with `Error(string)`, e.g.
///        "cross-VM bridge call refused: target cosmwasm:<addr> is not allowlisted".
///      - Since v3.2.5 the precompile returns `abi.encode(bytes)`: when it is
///        active the reply is ALWAYS at least 64 bytes; decode the callee's
///        raw return value with `abi.decode(ret, (bytes))`.
///      - The nested Native execution is JOURNALED against the EVM frame:
///        if the calling EVM transaction reverts, the Native side is rolled
///        back too — and a Native failure reverts the EVM side. One
///        transaction, both VMs, all-or-nothing.
///      - The precompile refuses STATICCALL and meters the nested call
///        against the calling frame's remaining gas.
///      - On a network where the precompile is INACTIVE (mainnet today) a
///        call to 0x0901 SUCCEEDS WITH EMPTY RETURNDATA and executes
///        nothing. The `ok` flag alone therefore proves nothing — callers
///        MUST validate the reply (VestCross requires >= 64 bytes).
interface ICrossVm {
    /// @param targetVM       Target VM id. 1 = QoreChain Native (CosmWasm).
    /// @param targetContract Bech32 address of the Native contract
    ///                       (must be in `bridge_allowed_targets`).
    /// @param payload        Execute message for the target, UTF-8 JSON bytes.
    /// @return result        The target contract's raw reply bytes (the
    ///                       precompile's abi.encode(bytes) wrapper is
    ///                       unwrapped by this typed declaration).
    function executeCrossVMCall(
        uint8 targetVM,
        string calldata targetContract,
        bytes calldata payload
    ) external returns (bytes memory result);
}


// File contracts/v2/VestCrossV2.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.24;




/// @title VestCross v2 — cross-VM vesting with a Native allowance journal.
/// @notice Vesting schedules live on the EVM lane and pay out a project
///         ERC20 (`payoutToken`). Every claim ALSO executes, inside the
///         same transaction, a CrossVM Bridge call (precompile 0x0901) to
///         the allowlisted CW20 WDT contract on the Native lane, sending
///         `increase_allowance` for the beneficiary's Native address in
///         exactly the claimed amount. The WDT allowance — owner: this
///         contract's Native account, spender: the beneficiary — is the
///         public Native-side ledger of the vesting:
///
///             ERC20 paid out == WDT allowance == claimedAmount
///
///         for every schedule, verifiable by anyone on both lanes.
///
/// @dev Why v2 exists (the honest version — see README "Why v2 exists"):
///      v1 paid the CW20 WDT itself out of a Native escrow. That design is
///      sound and fully proven locally, but it cannot run live: the whole
///      WDT supply (1,000,000,000 base units) sits untouched in its
///      creator's account, no faucet/AMM/mint/wrap route exists, and new
///      CW20 instantiation is permissioned to `Nobody` chain-wide, so no
///      substitute CW20 can be created either (full investigation in
///      deployments.testnet.json and SELF_TOKEN_ROUTE.md). What the chain
///      DOES allow without any WDT balance is `increase_allowance`: an
///      allowance is a pure ledger entry in cw20-base. v2 therefore moves
///      the vested asset to the EVM lane (a self-issued ERC20, deployed
///      permissionlessly) and journals every claim into the allowlisted
///      Native contract — the shape the fest's own Cross-VM examples call
///      "EVM token with Native vesting".
///
///      Atomicity is unchanged from v1 and remains the point: the bridge
///      journals the nested Native execution against the EVM frame. The
///      bridge call runs FIRST; if it fails (allowlist refusal, CW20
///      error, inactive precompile) the claim reverts before any ERC20
///      moves. If the ERC20 transfer were to fail after the bridge call,
///      the revert rolls the Native allowance back with it. `claimedAmount`
///      is written only after BOTH legs succeeded, so the three-way
///      invariant above can never be violated by a partial claim.
contract VestCrossV2 is ReentrancyGuard {
    using SafeERC20 for IERC20;

    // ────────────────────────────────────────────────────────────────────
    // Errors
    // ────────────────────────────────────────────────────────────────────
    error InvalidCrossVmPrecompile();
    error InvalidWdtContract();
    error InvalidPayoutToken();
    error InvalidBeneficiary();
    error InvalidBeneficiaryNative();
    error InvalidTotalAmount();
    error InvalidDuration();
    error CliffExceedsDuration();
    error InsufficientEscrow();
    error InvalidSchedule();
    error NotBeneficiary();
    error NotFunder();
    error NotOwner();
    error NothingToClaim();
    error ScheduleIsRevoked();
    error NotRevocable();
    error AlreadyRevoked();
    error RevokeAfterCliff();
    error EscrowNativeAlreadySet();
    error CrossVmEmptyReply();
    error CrossVmCallFailed(string reason);

    // ────────────────────────────────────────────────────────────────────
    // Constants & configuration
    // ────────────────────────────────────────────────────────────────────

    /// @notice CrossVM target id for QoreChain Native (CosmWasm).
    uint8 public constant TARGET_VM_NATIVE = 1;

    /// @dev Since chain v3.2.5 an active bridge ALWAYS returns
    ///      abi.encode(bytes), i.e. at least 64 bytes. A shorter reply
    ///      means the precompile is inactive (it no-ops with empty
    ///      returndata) — the journal entry provably did not happen, so
    ///      the claim must not count. Same guard as v1.
    uint256 internal constant MIN_CROSSVM_REPLY = 64;

    /// @notice The CrossVM Bridge precompile (0x0901 on Diana). Injected
    ///         so tests can substitute a mock.
    address public immutable crossVm;

    /// @notice Bech32 address of the CW20 contract the Native journal is
    ///         written to (on Diana: the allowlisted WDT contract).
    string public wdtContract;

    /// @notice The ERC20 paid out on claims (the vested asset).
    IERC20 public immutable payoutToken;

    /// @notice Deployer. Only used to set `escrowNativeAddress` once.
    address public owner;

    /// @notice The qor1 (Native) form of THIS contract's address — the
    ///         account the bridge acts for on the Native lane, i.e. the
    ///         OWNER of every WDT allowance this contract grants. Set
    ///         once, right after deployment; informational (the bridge
    ///         derives the Native sender itself) but needed by frontends
    ///         and verifiers to query the allowance ledger.
    string public escrowNativeAddress;

    // ────────────────────────────────────────────────────────────────────
    // Schedules
    // ────────────────────────────────────────────────────────────────────
    struct Schedule {
        address funder; // creator; the only account that may revoke
        address beneficiary; // EVM address allowed to call claim()
        string beneficiaryNative; // qor1 spender of the WDT allowance journal
        uint256 totalAmount; // total ERC20 base units the schedule pays out
        uint256 claimedAmount; // paid out so far (written post-success only)
        uint64 start; // block.timestamp at creation
        uint64 cliffSeconds; // no vesting before start + cliffSeconds
        uint64 durationSeconds; // fully vested at start + durationSeconds
        bool revocable; // funder may revoke — but only before the cliff
        bool revoked;
    }

    Schedule[] private _schedules;

    /// @notice Sum over live schedules of (totalAmount - claimedAmount):
    ///         the payout tokens this contract is committed to pay. Always
    ///         <= the contract's token balance (enforced at creation).
    uint256 public totalReserved;

    // ────────────────────────────────────────────────────────────────────
    // Events
    // ────────────────────────────────────────────────────────────────────
    event ScheduleCreated(
        uint256 indexed scheduleId,
        address indexed funder,
        address indexed beneficiary,
        string beneficiaryNative,
        uint256 totalAmount,
        uint64 start,
        uint64 cliffSeconds,
        uint64 durationSeconds,
        bool revocable
    );

    /// @notice Emitted only after BOTH legs of the claim succeeded: the
    ///         Native allowance journal (bridge) and the ERC20 payout.
    ///         `nativeReply` is the CW20 contract's raw reply as returned
    ///         by the precompile (empty for CW20 allowance messages).
    event VestingClaimed(
        uint256 indexed scheduleId,
        address indexed beneficiary,
        string beneficiaryNative,
        uint256 amount,
        uint256 totalClaimed,
        bytes nativeReply
    );

    event ScheduleRevoked(
        uint256 indexed scheduleId,
        address indexed funder,
        uint256 unvestedAmount
    );

    event EscrowNativeAddressSet(string nativeAddress);

    // ────────────────────────────────────────────────────────────────────
    // Construction
    // ────────────────────────────────────────────────────────────────────
    /// @param crossVmPrecompile  Address of the CrossVM Bridge precompile
    ///                           (0x0000000000000000000000000000000000000901 on Diana).
    /// @param wdtContractAddress Bech32 address of the allowlisted CW20
    ///                           contract used as the Native journal.
    /// @param payoutTokenAddress The ERC20 this contract escrows and pays.
    constructor(
        address crossVmPrecompile,
        string memory wdtContractAddress,
        address payoutTokenAddress
    ) {
        if (crossVmPrecompile == address(0)) {
            revert InvalidCrossVmPrecompile();
        }
        if (bytes(wdtContractAddress).length == 0) {
            revert InvalidWdtContract();
        }
        if (payoutTokenAddress == address(0)) {
            revert InvalidPayoutToken();
        }
        crossVm = crossVmPrecompile;
        wdtContract = wdtContractAddress;
        payoutToken = IERC20(payoutTokenAddress);
        owner = msg.sender;
    }

    /// @notice Record the Native (qor1) form of this contract's address.
    ///         One-time, owner-only.
    function setEscrowNativeAddress(string calldata nativeAddress) external {
        if (msg.sender != owner) revert NotOwner();
        if (bytes(escrowNativeAddress).length != 0) {
            revert EscrowNativeAlreadySet();
        }
        if (bytes(nativeAddress).length == 0) {
            revert InvalidBeneficiaryNative();
        }
        escrowNativeAddress = nativeAddress;
        emit EscrowNativeAddressSet(nativeAddress);
    }

    // ────────────────────────────────────────────────────────────────────
    // Funding & schedule lifecycle
    // ────────────────────────────────────────────────────────────────────
    /// @notice Payout tokens held by this contract that are NOT committed
    ///         to any live schedule — the amount new schedules may reserve.
    ///         Fund the contract by transferring `payoutToken` to it.
    function unreservedBalance() public view returns (uint256) {
        return payoutToken.balanceOf(address(this)) - totalReserved;
    }

    /// @notice Create a vesting schedule, backed by payout tokens already
    ///         transferred to this contract (see `unreservedBalance`).
    /// @param beneficiary       EVM address that may claim (and is paid).
    /// @param beneficiaryNative qor1 address recorded as the spender in
    ///                          the WDT allowance journal for each claim.
    /// @param totalAmount       Total ERC20 base units to vest.
    /// @param cliffSeconds      Seconds from creation before anything vests.
    /// @param durationSeconds   Seconds from creation until fully vested
    ///                          (linear between start and start+duration,
    ///                          zero before the cliff). Must be >= cliff.
    /// @param revocable         If true, the funder may revoke BEFORE the
    ///                          cliff (after the cliff the schedule is
    ///                          irrevocable).
    function createSchedule(
        address beneficiary,
        string calldata beneficiaryNative,
        uint256 totalAmount,
        uint64 cliffSeconds,
        uint64 durationSeconds,
        bool revocable
    ) external returns (uint256 scheduleId) {
        if (beneficiary == address(0)) revert InvalidBeneficiary();
        if (bytes(beneficiaryNative).length == 0) {
            revert InvalidBeneficiaryNative();
        }
        if (totalAmount == 0) revert InvalidTotalAmount();
        if (durationSeconds == 0) revert InvalidDuration();
        if (cliffSeconds > durationSeconds) revert CliffExceedsDuration();
        if (unreservedBalance() < totalAmount) revert InsufficientEscrow();

        scheduleId = _schedules.length;
        _schedules.push(
            Schedule({
                funder: msg.sender,
                beneficiary: beneficiary,
                beneficiaryNative: beneficiaryNative,
                totalAmount: totalAmount,
                claimedAmount: 0,
                start: uint64(block.timestamp),
                cliffSeconds: cliffSeconds,
                durationSeconds: durationSeconds,
                revocable: revocable,
                revoked: false
            })
        );
        totalReserved += totalAmount;

        emit ScheduleCreated(
            scheduleId,
            msg.sender,
            beneficiary,
            beneficiaryNative,
            totalAmount,
            uint64(block.timestamp),
            cliffSeconds,
            durationSeconds,
            revocable
        );
    }

    /// @notice Revoke a schedule. Only the funder, only if revocable, and
    ///         ONLY BEFORE THE CLIFF (same rule as v1). The reservation is
    ///         released back to the unreserved pool; nothing is owed
    ///         pre-cliff because nothing has vested.
    function revoke(uint256 scheduleId) external {
        Schedule storage s = _scheduleAt(scheduleId);
        if (msg.sender != s.funder) revert NotFunder();
        if (!s.revocable) revert NotRevocable();
        if (s.revoked) revert AlreadyRevoked();
        if (block.timestamp >= uint256(s.start) + uint256(s.cliffSeconds)) {
            revert RevokeAfterCliff();
        }
        s.revoked = true;
        uint256 unvested = s.totalAmount - s.claimedAmount;
        totalReserved -= unvested;
        emit ScheduleRevoked(scheduleId, msg.sender, unvested);
    }

    // ────────────────────────────────────────────────────────────────────
    // Claim — the cross-VM payout + journal
    // ────────────────────────────────────────────────────────────────────
    /// @notice Claim everything currently vested. Leg 1 (Native): the
    ///         bridge writes the claim into the WDT allowance journal.
    ///         Leg 2 (EVM): the ERC20 payout. Effects are recorded only
    ///         after both legs succeed; any failure reverts the whole
    ///         transaction, so EVM balances, the contract's accounting and
    ///         the Native allowance can never disagree.
    /// @return amount ERC20 base units paid to the beneficiary.
    function claim(
        uint256 scheduleId
    ) external nonReentrant returns (uint256 amount) {
        Schedule storage s = _scheduleAt(scheduleId);
        if (msg.sender != s.beneficiary) revert NotBeneficiary();
        if (s.revoked) revert ScheduleIsRevoked();

        amount = vestedAmount(scheduleId) - s.claimedAmount;
        if (amount == 0) revert NothingToClaim();

        // Leg 1 — Native journal via the bridge.
        bytes memory payload = increaseAllowancePayload(
            s.beneficiaryNative,
            amount
        );
        bytes memory callData = abi.encodeCall(
            ICrossVm.executeCrossVMCall,
            (TARGET_VM_NATIVE, wdtContract, payload)
        );
        (bool ok, bytes memory ret) = crossVm.call(callData);
        if (!ok) revert CrossVmCallFailed(_revertReason(ret));
        // An inactive precompile returns success + empty data and executed
        // nothing. Never count a claim on an empty reply.
        if (ret.length < MIN_CROSSVM_REPLY) revert CrossVmEmptyReply();
        bytes memory nativeReply = abi.decode(ret, (bytes));

        // Leg 2 — EVM payout. If this reverts, the whole transaction (and
        // with it the journaled Native allowance) rolls back.
        payoutToken.safeTransfer(msg.sender, amount);

        // Effects — strictly AFTER both legs succeeded.
        s.claimedAmount += amount;
        totalReserved -= amount;

        emit VestingClaimed(
            scheduleId,
            msg.sender,
            s.beneficiaryNative,
            amount,
            s.claimedAmount,
            nativeReply
        );
    }

    // ────────────────────────────────────────────────────────────────────
    // Views & helpers
    // ────────────────────────────────────────────────────────────────────
    function scheduleCount() external view returns (uint256) {
        return _schedules.length;
    }

    function getSchedule(
        uint256 scheduleId
    ) external view returns (Schedule memory) {
        return _scheduleAt(scheduleId);
    }

    /// @notice Vested amount right now.
    function vestedAmount(
        uint256 scheduleId
    ) public view returns (uint256) {
        return vestedAmountAt(scheduleId, block.timestamp);
    }

    /// @notice Vested amount at an arbitrary timestamp. Zero before the
    ///         cliff; linear from `start` afterwards; total at/after
    ///         start+duration. A revoked schedule vests nothing beyond
    ///         what was already claimed.
    function vestedAmountAt(
        uint256 scheduleId,
        uint256 timestamp
    ) public view returns (uint256) {
        Schedule storage s = _scheduleAt(scheduleId);
        if (s.revoked) return s.claimedAmount;
        uint256 start = uint256(s.start);
        if (timestamp < start + uint256(s.cliffSeconds)) return 0;
        if (timestamp >= start + uint256(s.durationSeconds)) {
            return s.totalAmount;
        }
        return (s.totalAmount * (timestamp - start)) / uint256(s.durationSeconds);
    }

    /// @notice Amount a claim would pay out right now.
    function claimableAmount(
        uint256 scheduleId
    ) public view returns (uint256) {
        Schedule storage s = _scheduleAt(scheduleId);
        if (s.revoked) return 0;
        return vestedAmount(scheduleId) - s.claimedAmount;
    }

    /// @notice The exact CW20 execute message `claim` sends through the
    ///         bridge, as UTF-8 JSON bytes. Public so frontends, tests and
    ///         the live-proof script can reproduce the payload byte-for-byte.
    /// @dev `spender` is a bech32 address ([a-z0-9] only, no JSON escaping
    ///      needed) and `amount` is a decimal string, per the CW20 spec.
    function increaseAllowancePayload(
        string memory spender,
        uint256 amount
    ) public pure returns (bytes memory) {
        return
            bytes(
                string.concat(
                    '{"increase_allowance":{"spender":"',
                    spender,
                    '","amount":"',
                    _toDecimalString(amount),
                    '"}}'
                )
            );
    }

    /// @notice The function selector this contract uses for the bridge
    ///         (must be 0x3c11078c — see ICrossVm).
    function crossVmSelector() public pure returns (bytes4) {
        return ICrossVm.executeCrossVMCall.selector;
    }

    // ────────────────────────────────────────────────────────────────────
    // Internals
    // ────────────────────────────────────────────────────────────────────
    function _scheduleAt(
        uint256 scheduleId
    ) internal view returns (Schedule storage) {
        if (scheduleId >= _schedules.length) revert InvalidSchedule();
        return _schedules[scheduleId];
    }

    /// @dev Minimal uint -> decimal string (CW20 serialises Uint128 as a
    ///      string). Hand-rolled, as in v1, to keep the deployed bytecode
    ///      free of the Cancun-only `mcopy` paths in OZ 5.6's Bytes lib.
    function _toDecimalString(
        uint256 value
    ) internal pure returns (string memory) {
        if (value == 0) return "0";
        uint256 temp = value;
        uint256 digits = 0;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits--;
            buffer[digits] = bytes1(uint8(48 + (value % 10)));
            value /= 10;
        }
        return string(buffer);
    }

    /// @dev Extract the reason string from a bridge refusal (the bridge
    ///      reverts with Error(string)); pass it through verbatim so an
    ///      on-chain refusal is self-explanatory. Same helper as v1.
    function _revertReason(
        bytes memory ret
    ) internal pure returns (string memory) {
        if (ret.length >= 68) {
            bytes4 selector;
            assembly {
                selector := mload(add(ret, 32))
            }
            if (selector == bytes4(0x08c379a0)) {
                bytes memory encoded = new bytes(ret.length - 4);
                for (uint256 i = 0; i < encoded.length; i++) {
                    encoded[i] = ret[i + 4];
                }
                return abi.decode(encoded, (string));
            }
        }
        return "cross-VM call reverted without a reason string";
    }
}
