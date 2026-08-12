import { network } from "hardhat";

const { ethers } = await network.create();

async function main() {
    const proxyAddress = "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512";

    const bank = await ethers.getContractAt("BankV2", proxyAddress);
    const [owner] = await ethers.getSigners();

    console.log("Owner:", owner.address);

    console.log("Contract Owner:", await bank.owner());

    console.log("Paused:", await bank.paused());

    console.log(
        "Current Balance:",
        ethers.formatEther(await bank.balances(owner.address)),
        "ETH"
    );

    await (
        await bank.deposit({
            value: ethers.parseEther("1")
        })
    ).wait();

    console.log(
        "Balance After Deposit:",
        ethers.formatEther(await bank.balances(owner.address)),
        "ETH"
    );

    await (
        await bank.withdraw(
            ethers.parseEther("0.3")
        )
    ).wait();

    console.log(
        "Balance After Withdraw:",
        ethers.formatEther(await bank.balances(owner.address)),
        "ETH"
    );

    await (await bank.pause()).wait();
    console.log("Paused:", await bank.paused());

    await (await bank.unpause()).wait();
    console.log("Paused:", await bank.paused());

    console.log(
        "Interest Rate:",
        (await bank.interestRate()).toString()
    );

    await (await bank.setInterestRate(500)).wait();

    console.log(
        "Updated Interest Rate:",
        (await bank.interestRate()).toString()
    );

    await (await bank.accrueInterest()).wait();

    console.log(
        "Balance After Interest:",
        ethers.formatEther(await bank.balances(owner.address)),
        "ETH"
    );

    console.log(
        "Version:",
        (await bank.version()).toString()
    );
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});