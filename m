Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797912097;
	b=GR+AXR/xCxogUdSiLB+gLV7/6/3NFOYHEFlidkZ9rfPukoKvT92XP655PCmV6DLXSNv1
	 iiTIRm9n9dfba1YvHmyoQQuVc1APGQEoOdU+EyomtoZEn6/g3yz0rMMT9TRUglJf49qJ9
	 u/jyxp5/s8q4A3mqPRVv+7H6gH3WMb0xg/CJEvPEtMeKOGbmo7Z8qp+gDpdJ2wakxq7XW
	 G+oti4tUuQUUbsgEhUj5Fk3P6TJ6XUAR+GMtqjhc4ieoknlUXIxPA2j2QyUXKZ+xsGTwG
	 n0VwizPtAwDk2lJAriwi1gwoLeItg5Jo9SNaxzEBZLVr88aBMERwhprXo0bTYyDZ3eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912097;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=eOP5+08ujsYHqsL/3bffYk4gIB3jDlBuMN9fpBzgmwA=;
	b=3t+1oS7JnSMh+BHWa5q88Fhs0MXVzvd1ft1tuJgq84uOQka0AwR+gzWTLzsylvpbCfBS
	 FU9GhHzh2nQ1Z2gIRtctfPqJtmLf+63qkzK+Xiw6WL3OiOefL5bQgmKJRVIj47qvyJaIt
	 5HBYhwSCivFyWciIINNEz+oqVLH1JX0c0q7/Yah0qlhZ6Dl0CtZjObMNAAdeRS2tJ3YeG
	 M6OkYADt/VoEkBg1+/Bl1/pYIjKiQykH6P3iDVvJb6mv7HvQoL9572/3w6LO9yJa+ckO0
	 WVDaekvRH6txJ7j30AG7SyqXoVKz9ZuTYQlcvgS8CgI1ntHeq2tsonvFX5z1lpmqUtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=TXyfla3p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E0D606A6A6;
	Tue, 22 Dec 2026 04:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E0D606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=TXyfla3p
ARC-Seal: i=1; a=rsa-sha256; t=1797911897; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=IZzD64Y+bSk02nLuYC6Ah9sNgPhjGDmqJODRZU32U4y5j6B52zzZ1hyjQdm2ASHHUFm/qv6LVdwwCubyoy9wx78PXpwu38yiLV5S8bIlLTvp+ze6pA7mdqz+bp+3+/cC5Ow6HRWnwdYEW4V2xxy6foXd+T0fRTa22cTAVDEtGkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911897; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=eOP5+08ujsYHqsL/3bffYk4gIB3jDlBuMN9fpBzgmwA=; 
	b=Iv27Nk70Fmjiel7Z/uWAUqg2BAbKnRECAG5HplnEGejbWOVwfRXYMH8vzqf/Fxjn+D8Diqcga5CtJQn6gMehD9Zp4ldjIwLt2pIHu70xy0kGf/28hsKUxNv8nV1xV/XcoWddCAUzg68j2yVWlWPgzt4DITTuRiOoafcJhklWSFQ=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=TXyfla3p/P+3HBKT2wW8hb3Zu0sP9TMHxtDvmez+d8dwLIT/hsHNrgn6obFGOx98qhsya2s+ps+WRicN4LveXUSbpqWSw+2uX4tO7gqc0eJfENdDDR62EeAREGDSfxeeCoy1WzUo18i+n20JmttGspX9syay/rpkGsQkIysLLCg=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=eOP5+08ujsYHqsL/3bffYk4gIB3jDlBuMN9fpBzgmwA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911896325852.3737224519215;
	Tue, 22 Dec 2026 09:28:16 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v4 00/21] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
Date: Tue, 22 Dec 2026 03:58:00 +0000
Message-Id: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WQzU7DMBCEXyXyGSP/1kmEEO+BenDWa2ogNthpB
 Kry7rhuuVBxHO3stzN7IgVzwELG7kQyrqGEFKtQdx2Bg40vSIOrmggmdpxzQctstGa0JKgTunI
 Kg0enJQ58UqSufWT04ashn/cXXY7TK8Jy5lwdGT+P9dZysZHJFqSQ5jksY2eUmEBPngMXToHtd
 w6lU9qDlMqYnkspnNPt2Iyl2BZy7B5aRiEEBTvbmCi8v9FVUkadHYSzzPpeu6cQPeaYmJDsPsT
 Hfyhc/VICAF1FpWjWG9UbbgdQN5Rz00MoS8rf7ZerbMWusP72bS2YlIPh/myQ+g+S7Ldt+wEqP
 3g9nwEAAA==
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Andrei-Lucian Bogza <andreilucianbogza@gmail.com>, 
 Aditya Choudhury <mail@inferno0230.in>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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
Changes in v4:
- Collect tags.
- Drop the cpufreq-qcom-hw and qcom-ipcc bindings, already applied
  (Viresh, Jassi)
- qcom,snps-dwc3: Add a separate interrupt constraint for Camano with
  exactly its five interrupts instead of sharing the Milos one
  (Krzysztof)
- dtsi:
  - Route the TSENS uplow interrupts through the PDC so they can wake
    the system (Konrad)
  - Use 0x0 instead of 0 in reg (Konrad)
  - Use the qcom,camano-tcsrcc compatible, as in the TCSR binding
    (Krzysztof)
- Link to v3: https://patch.msgid.link/20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in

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
Aditya Choudhury (21):
      soc: qcom: socinfo: Add SoC ID for SM7550
      soc: qcom: pd-mapper: Add support for Camano
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document the Camano QMP UFS PHY
      dt-bindings: phy: qcom,snps-eusb2-phy: Document the Camano eUSB2 PHY
      dt-bindings: qcom,pdc: document the Camano Power Domain Controller
      dt-bindings: arm-smmu: document the support on Camano
      dt-bindings: nvmem: qfprom: Add Camano compatible
      dt-bindings: thermal: qcom-tsens: document the Camano Temperature Sensor
      dt-bindings: crypto: qcom,prng: document Camano
      dt-bindings: firmware: qcom,scm: document Camano SCM Firmware Interface
      dt-bindings: soc: qcom,aoss-qmp: document the Camano Always-On Subsystem side channel
      dt-bindings: soc: qcom: qcom,pmic-glink: document Camano compatible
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
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../devicetree/bindings/crypto/qcom,prng.yaml      |    1 +
 .../devicetree/bindings/crypto/qcom-qce.yaml       |    1 +
 .../devicetree/bindings/dma/qcom,gpi.yaml          |    1 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    2 +
 .../bindings/interconnect/qcom,msm8998-bwmon.yaml  |    2 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    |    1 +
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |    1 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,snps-eusb2-phy.yaml          |    1 +
 .../bindings/soc/qcom/qcom,aoss-qmp.yaml           |    1 +
 .../bindings/soc/qcom/qcom,pmic-glink.yaml         |    1 +
 .../devicetree/bindings/thermal/qcom-tsens.yaml    |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |   21 +
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts   |  681 ++++
 arch/arm64/boot/dts/qcom/camano.dtsi               | 3808 ++++++++++++++++++++
 drivers/soc/qcom/qcom_pd_mapper.c                  |    1 +
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 24 files changed, 4542 insertions(+), 2 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261112-sm7550-soc-id-v1-c9fed53e91b4
prerequisite-message-id: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
prerequisite-patch-id: bda43aa649ee5769e3290759e7a24c1f0c65bff3
prerequisite-patch-id: ebbcd42847b48dfc7b3a94269c867a6bea6b0f58
prerequisite-patch-id: 99651a92d22fbaa9a913a30bbba04ffb05634467
prerequisite-patch-id: e5ec8e65ea24ad699acd4908fee857694d78dfd7
prerequisite-patch-id: cc316773e7067119eb7a602dcdfb34ff48ebcd57
prerequisite-message-id: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
prerequisite-patch-id: 0c120428e7a159c2ffbcf6a74752d346ee0c48fb
prerequisite-patch-id: 14a6938a25a2cf02316be330d25cec32b69354c8

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

