import { network } from "hardhat";

async function main() {
    const { ethers } = await network.connect();

    // Deploy BankV1
    const Bank = await ethers.getContractFactory("BankV1");
    const bank = await Bank.deploy();
    await bank.waitForDeployment();

    console.log("BankV1:", bank.target);

    // Deploy Proxy
    const Proxy = await ethers.getContractFactory("Proxy");
    const proxy = await Proxy.deploy(bank.target);
    await proxy.waitForDeployment();

    console.log("Proxy :", proxy.target);
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});