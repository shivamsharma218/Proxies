import { network } from "hardhat";

async function main() {
    const { ethers } = await network.create();

    const proxyAddress = "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512";
    const bankV2Address = "0xCf7Ed3AccA5a467e9e704C703E8D87F634fB0Fc9";

    const proxy = await ethers.getContractAt("Proxy", proxyAddress);

    const tx = await proxy.upgrade(bankV2Address);
    await tx.wait();

    console.log("Proxy upgraded");
    console.log("New Implementation:", await proxy.implementation());
}

main().catch((err) => {
    console.error(err);
    process.exitCode = 1;
});