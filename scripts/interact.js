import { network } from "hardhat";

async function main() {
    const { ethers } = await network.connect();

    const proxyAddress = "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512";

    
    const bank = await ethers.getContractAt("BankV1", proxyAddress);

    const [owner] = await ethers.getSigners();

    console.log("Owner:", owner.address);

    let tx = await bank.initialize(owner.address);
    await tx.wait();

    console.log("Initialized");


    console.log("Owner stored:", await bank.owner());
}

main().catch((err) => {
    console.error(err);
    process.exitCode = 1;
});