Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246497;
	b=oaKfCevfFCZC6K5kziJyOlQM7UkWEdjVEga9HAkjb72PSlBtP1Tq7bcYXvbcwsQJwjYT
	 NqpzqYWsBCNljmp1arAdRvyMpPH5KkIiBVc9w/3y86vJCmtOrMqflE5gmUcmv/iD1sr1R
	 jC2NTeMXG6V+oUFg6/vjs2f64aMTvsdn+2bs8YgS8t5HcOagdjHFwKbe+Ra6Vg/95LOXU
	 o09Bsg2esxRVQYJgCqJSgdDXznZb/Hovir4peNOk/U4cAzrb1/V8MCVOuuBtCkyjUjG77
	 3IXToSNwV5bAI6JIdXB5zfk2SquDnEgesbP3kvY4XdsRu/tH78gj4ic+3VLtAT3/Ujw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246497;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=k1LcseV6QqT2f8jUt3d00fLrCTFGIz7lgfluivzuUzw=;
	b=flhs0nYioy5V9K6nXG/jQ2RU94wZsnXqK2U2wMuAFphzi2eIyftJfnhjVYkv2ZuH4Tf/
	 RqQ5oU8wwgoMOPkVYZNcQtkT9eVEVpZMEVa1XFS2L3AkomBAqDgCP2y4UA+/8vSetEYVp
	 fDoLynBErEhcuRB3BhUOJb076vy/OLVNavhOx5fQNgF0obcnH6TlfhUBILu4b55+/HhQH
	 ts1xt+1ewb4jUlX+C9in4eNZVMdw4zXSvvOyBKSgVKKF3MQU1aQAnU0kBZy8PdeRW+WA4
	 lYiKQEosy+ADUl4pfNTxlSxWkU+2lgS0pnWE9TLh2/gZdYECqWu/Gv4SH1IR/4akxqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=NUMXHQSc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EBB606A32C;
	Mon, 14 Dec 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EBB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=NUMXHQSc
ARC-Seal: i=1; a=rsa-sha256; t=1797246391; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Rv3b3EKgG2dEthMAYngYWZYrJPXjgIsn5GzeGQ4KY6vNVZkO9rmUjZOj5yhbQsck7iKBqqFZVo8xPq/edHyvT4V03f3+tEcbJMh2iJk91tkMCxOarl+BE0ShpkqJSg9KcNilo/kUOz/nysnSbAMJs68FPoQ88LUpi3H9jsXkW5g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246391; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=k1LcseV6QqT2f8jUt3d00fLrCTFGIz7lgfluivzuUzw=; 
	b=OCsbqfBBiAVwUNpZfn6hRr8Mw3aU8BZBp4jl4TnOsPQ+PqyQCJiwGU25/NiTtHGok+9khoDhQKvf8b+5df1ynLadHNA8eBgtJMcU1B0LocblBnoD/vyRULYI53tt3LbQZmj/d4N64RqRqARWOP8sA9gNZBMOcxoWuOehNFwwGFI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=NUMXHQSc63a6eS4e3/xM4Ml/ffejiu8GpkeaCoQdYOENjOD8IDGuSXmjx3Lek04OBAJHeCcf4qo+CM3mOuOfxLe+h0JQYNCWXfSl4AmcCT9u48KDgn5+woMUR8/iSbOoyVLj7fvUTN0zeNpFM5bbY7nTTnIS7T82yGmt/wnIPv8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=k1LcseV6QqT2f8jUt3d00fLrCTFGIz7lgfluivzuUzw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246388836483.58502259263526;
	Mon, 14 Dec 2026 16:36:28 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v2 00/22] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
Date: Mon, 14 Dec 2026 11:06:18 +0000
Message-Id: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOy07DMBBFfyXyGiOPnZcjVPEfqIvxdAYMxKFxW
 iFV/XechB0Llldz75lzU5nnyFkN1U3NfI05TqkE+1ApesP0yjqeSlbW2BYArM5j1zRG54nKRV9
 Bkxc+NY49hFqV2dfMEr835Mtxz/kS3pmWlfPbmPl8Kb+WvaYCZtY0jWNchsoQStc7EXDSdbWVH
 lrjO/GBMfTOFBNsfO9W1Mg54yY5VE+bo4VaE46YJk2fH6ug0XXbgycCaSQ8xyQ8p8lYZx5jOvx
 LiUQ7hYxz6NAAoPlDOd7vP14015VMAQAA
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
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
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
https://lore.kernel.org/r/20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in
https://lore.kernel.org/r/20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in
https://lore.kernel.org/r/20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in
https://lore.kernel.org/r/20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in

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

---
Aditya Choudhury (22):
      soc: qcom: socinfo: Add SoC ID for SM7550
      soc: qcom: pd-mapper: Add support for Camano
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document the Camano QMP UFS PHY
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
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    1 +
 .../bindings/interconnect/qcom,msm8998-bwmon.yaml  |    2 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../devicetree/bindings/mailbox/qcom-ipcc.yaml     |    1 +
 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    |    1 +
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |    1 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/soc/qcom/qcom,aoss-qmp.yaml           |    1 +
 .../bindings/soc/qcom/qcom,pmic-glink.yaml         |    1 +
 .../devicetree/bindings/thermal/qcom-tsens.yaml    |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 arch/arm64/boot/dts/qcom/camano-oneplus-benz.dts   |  678 ++++
 arch/arm64/boot/dts/qcom/camano.dtsi               | 3943 ++++++++++++++++++++
 drivers/soc/qcom/qcom_pd_mapper.c                  |    1 +
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 25 files changed, 4657 insertions(+), 2 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261112-sm7550-soc-id-v1-c9fed53e91b4
prerequisite-message-id: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
prerequisite-patch-id: 6b773a8c720213a48612200afca8e92bc2a54f45
prerequisite-patch-id: e269bd21662f9796ef2d3efb5e2ddd69fc9e4d8a
prerequisite-patch-id: 99651a92d22fbaa9a913a30bbba04ffb05634467
prerequisite-patch-id: e5ec8e65ea24ad699acd4908fee857694d78dfd7
prerequisite-patch-id: 93c14a6e995fd728c4c2cf7538ff815981fd7d89
prerequisite-message-id: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
prerequisite-patch-id: 452041fc56228c23cbbb7c0db4a1782c6cdd8b37
prerequisite-patch-id: 801e2bc8e97312983014e014ab61d580ef269d52

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

