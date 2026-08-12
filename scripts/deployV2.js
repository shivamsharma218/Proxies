import { network } from "hardhat";

async function main() {
    const { ethers } = await network.connect();

    const BankV2 = await ethers.getContractFactory("BankV2");

    const bankV2 = await BankV2.deploy();

    await bankV2.waitForDeployment();

    console.log("BankV2:", await bankV2.getAddress());
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});