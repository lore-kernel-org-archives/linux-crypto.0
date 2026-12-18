Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596788;
	b=etHHKNpbpZnivlYKtWa+ZihVcAynFaihxfJOwYM6cduXhdZ7XhhcU9GU+24ra8k/aI5p
	 qfuwCRWaaJsGdRZglBMhAm2xo/R+pz0E9JF4zbjdlUEXrrWJTSwIahCgOZxykOpQywPYp
	 azBh+3jbaMVX+D8XNJAiGV8Xn+yli+dmZBV/BRxUJ+tjyCk2QCIcoBTp1j8Ui37XItntC
	 WQTqcVa5uKMkQT+ziGYfHaCflQZbWwwkBasqRZHhW4WfQU6ep5Vke2eqoXcaXX1NP/Jre
	 F1Brs9nKCZasRIRTTmqIFNZJpS300zOd0MjdoEg31/hEOJU/f90ePqXMncmKfsavkxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596788;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=52Q4fCfji8nlEQW0+iEYZiL0Svf5D7TFC9dA7yFC8Js=;
	b=PBNH/eO+GLkIu6o4PSvMnMkgYq0LgV/DCDinRlLqHz2cwXKcjJFmEjUQE6Qo4K0Fqspo
	 +lx7WLKn1BAp3sZk1GPwnI1A6on15z+aadam6azdL72mApiBUeBOpMtLvfXh51lktEcnK
	 o72KytF3+hOyF+jUN3VNH9iXiYa/ssgFFuH0+GGSJ9jsbL41wBpoDqYMzGONJMeghM2kc
	 C3KyBxrwbEtQ0xRT9dgt0wW/+jSeHRu6RqGU83TKLG0xl2JET2mpVfd95h2rd2/jKHAE7
	 2KTFGoIhE/MjLsdrdJ/oOSKn3OpuCKeDcSKAqK8QvMFhV5TDdwjjhxt5C0Nfe91vQNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="ZQiv/XEk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46352606B89F;
	Fri, 18 Dec 2026 12:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46352606B89F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ZQiv/XEk
ARC-Seal: i=1; a=rsa-sha256; t=1797596716; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Z3F714b14L6V6GCJRweefuEve7rZgrFMAqW3WNSRXPWuCcadDcaGO4+zs59b7xcE12wbSdj4QSPMk2igXRZ8UQIfRq1aa7A00S+IRnBYHuMD8yDx2DsmTclKVLjmmtkglwOBVlbBXhTKH+q3+gjcthXskzWN2r94HdTqB/qmI/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596716; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=52Q4fCfji8nlEQW0+iEYZiL0Svf5D7TFC9dA7yFC8Js=; 
	b=PyNqUHn2kA3QAv//MiA1wSlT008/XzOazMz+tGIVNnEoMkfsGk/5ST4XF4eBOMP50fc1bwAYIz7WVzmfzdcw+LCqiGoFOcr0OWeLCsHQwthbxeBk/D2pxrCIcbQPYcHnCB6FqiTd1aHlyuAouYSdiy3MyTlm/GD+ZAIoE60vm3s=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=ZQiv/XEkwJFOp4TKMBwFAq0wSZjUmgRON76dtJR73qYhdN1P1clIl5BsxGtJEXdq7ns1cQu6RqkEZ4TIVrxmpOqJQVg1+kIkREshz/cPHF7RQAi1bQyTrrLjj90MBHUu7Bo2AOg7YAmTepEoDWTxfLZOTU1J/rWhLycK/YFX9pw=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=52Q4fCfji8nlEQW0+iEYZiL0Svf5D7TFC9dA7yFC8Js=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 179759671403771.93407355227589;
	Fri, 18 Dec 2026 17:55:14 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
Date: Fri, 18 Dec 2026 12:24:57 +0000
Message-Id: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTU7EMAwF4KtUWWOUv06SCiHugWaRug6EoQkkn
 QppNHcn08IKsXyy/fldWKUSqbKhu7BCa6wxpxbUXcfw1acXgji1zCSXByGEhDqbvudQM7YJrAL
 QBZp6RU6MmrWzj0Ihfm3k83HP9Ty+ES4352ej0Oe5/Vr2NTb6SoB5nuMydBx9MFaFIFQwRstgx
 YE7E9xIfrSKtya+d1bdqJlq9VvJoXvYOkphAf3sUwZ8P8EqgYNB5aS3Vms7PcUUqKTMpeL3MT3
 +p+hfJSLuSs+t0dYI71D/UY7X6zfKIFoTTAEAAA==
X-Change-ID: 20261112-sm7550-soc-id-v1-c9fed53e91b4
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

This series adds initial support for the Qualcomm Camano SoC (SM7550,
Snapdragon 7 Gen 3) and its first board, the OnePlus Nord CE 4 (benz).

It adds the SoC ID, the pd-mapper entry, the remaining bindings, the SoC
dtsi and the board dts. With it the phone boots to a shell, and UFS, USB
(peripheral), the keys, the vibrator, the flash LED, the SD card,
battery reporting and the ADSP, CDSP, MPSS and WPSS all work.

I sent the drivers as separate series. The dtsi includes the GCC and
interconnect headers from the clock and interconnect series, so those two
are listed below as dependencies. The pinctrl, power domain, remoteproc
and UFS series only add the compatibles used here:
https://patch.msgid.link/20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in
https://patch.msgid.link/20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in
https://patch.msgid.link/20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in
https://patch.msgid.link/20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in

---
Changes in v3:
- board: Use the strong internal pull-up on the vibrator I2C pins, as the
  stock firmware does
- arm: qcom: Explain why the compatible uses benz rather than the
  marketing name (Krzysztof)
- arm-smmu: Say which SMMU the compatible is for (Krzysztof)
- qcom,snps-dwc3: Explain why Camano goes with Milos in the interrupt
  constraints (Krzysztof)
- New patch documenting the Camano eUSB2 PHY, used as the specific
  compatible in the dtsi (Sashiko)
- qcom,scm: Add Camano to the list of SoCs allowed the wait-queue
  interrupt, as on the other recent SoCs (Sashiko)
- qcom,sc8280xp-qmp-ufs-phy: Keep the fallback blocks sorted (Sashiko)
- dtsi:
  - Use 4 interrupt cells for the GIC and describe the two PMU types with
    PPI partitions on PPI 7 (Sashiko)
  - Drop GIC_CPU_MASK_SIMPLE from the timer interrupts (Sashiko)
  - Drop the CPU thermal trips that sat above the critical trip (Sashiko)
  - Move the USB PHY reference from the board to the dtsi (Sashiko)
  - UFS: Use the Milos fallback and drop "jedec,ufs-2.0", as in the UFS
    binding (Krzysztof)
  - Enable QCE and its BAM, the driver is no longer marked BROKEN
- Collect Reviewed-by tags
- Link to v2: https://patch.msgid.link/20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in

Changes in v2:
- Send the SoC ID together with the SoC support, as Krzysztof asked.
- Use the Camano codename, as Konrad asked.
- Drop the qcom,ids.h patch. New SoC IDs go in
  include/linux/soc/qcom/socinfo.h now (commit d7875a9f4dbb), so the
  socinfo patch adds the define there.
- Krzysztof, I dropped your Reviewed-by from the socinfo patch because it
  changed. Please take another look. Konrad's Reviewed-by was on the
  qcom,ids.h patch, which is gone.
- Add the bindings, the SoC dtsi and the board dts.
- Link to v1: https://patch.msgid.link/20261112-sm7550-soc-id-v1-v1-0-57299906d81a@inferno0230.in

---
Aditya Choudhury (23):
      soc: qcom: socinfo: Add SoC ID for SM7550
      soc: qcom: pd-mapper: Add support for Camano
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document the Camano QMP UFS PHY
      dt-bindings: phy: qcom,snps-eusb2-phy: Document the Camano eUSB2 PHY
      dt-bindings: qcom,pdc: document the Camano Power Domain Controller
      dt-bindings: arm-smmu: document the support on Camano
      dt-bindings: mailbox: qcom-ipcc: document the Camano Inter-Processor Communication Controller
      dt-bindings: nvmem: qfprom: Add Camano compatible
      dt-bindings: thermal: qcom-tsens: document the Camano Temperature Sensor
      dt-bindings: crypto: qcom,prng: document Camano
      dt-bindings: firmware: qcom,scm: document Camano SCM Firmware Interface
      dt-bindings: soc: qcom,aoss-qmp: document the Camano Always-On Subsystem side channel
      dt-bindings: soc: qcom: qcom,pmic-glink: document Camano compatible
      dt-bindings: cpufreq: qcom-hw: document Camano CPUFREQ Hardware
      dt-bindings: usb: qcom,snps-dwc3: Add Camano compatible
      dt-bindings: crypto: qcom,inline-crypto-engine: document the Camano ICE
      dt-bindings: dma: qcom,gpi: document the Camano GPI DMA Engine
      dt-bindings: crypto: qcom-qce: Document the Camano crypto engine
      dt-bindings: interconnect: qcom-bwmon: Document Camano BWMONs
      dt-bindings: mmc: sdhci-msm: document the Camano SDHCI Controller
      dt-bindings: arm: qcom: Add Camano and the OnePlus Nord CE 4
      arm64: dts: qcom: Add initial Camano dtsi
      arm64: dts: qcom: Add OnePlus Nord CE 4

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    5 +
 .../bindings/cpufreq/cpufreq-qcom-hw.yaml          |    2 +
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../devicetree/bindings/crypto/qcom,prng.yaml      |    1 +
 .../devicetree/bindings/crypto/qcom-qce.yaml       |    1 +
 .../devicetree/bindings/dma/qcom,gpi.yaml          |    1 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    2 +
 .../bindings/interconnect/qcom,msm8998-bwmon.yaml  |    2 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../devicetree/bindings/mailbox/qcom-ipcc.yaml     |    1 +
 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    |    1 +
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |    1 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,snps-eusb2-phy.yaml          |    1 +
 .../bindings/soc/qcom/qcom,aoss-qmp.yaml           |    1 +
 .../bindings/soc/qcom/qcom,pmic-glink.yaml         |    1 +
 .../devicetree/bindings/thermal/qcom-tsens.yaml    |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts   |  681 ++++
 arch/arm64/boot/dts/qcom/camano.dtsi               | 3808 ++++++++++++++++++++
 drivers/soc/qcom/qcom_pd_mapper.c                  |    1 +
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 26 files changed, 4527 insertions(+), 2 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261112-sm7550-soc-id-v1-c9fed53e91b4
prerequisite-message-id: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
prerequisite-patch-id: bda43aa649ee5769e3290759e7a24c1f0c65bff3
prerequisite-patch-id: ebbcd42847b48dfc7b3a94269c867a6bea6b0f58
prerequisite-patch-id: 99651a92d22fbaa9a913a30bbba04ffb05634467
prerequisite-patch-id: e5ec8e65ea24ad699acd4908fee857694d78dfd7
prerequisite-patch-id: 93c14a6e995fd728c4c2cf7538ff815981fd7d89
prerequisite-message-id: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
prerequisite-patch-id: 0c120428e7a159c2ffbcf6a74752d346ee0c48fb
prerequisite-patch-id: 14a6938a25a2cf02316be330d25cec32b69354c8

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

