Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912476;
	b=0dVFxp+5kx/45WETprstRClpbNTW2X4lC4DlJ5D1yEaw37712NT1hyQ9PsrHReL6+yZ1
	 BIiVuY603I0SG1X3Gw8lfWXibfPNcJfyMHjNU6L7FnPEt0qIYpYvytExUTO6NRCH2ExGd
	 BkQB/nJrejfqZVLvh9ZhkqhtF7Sui0uvyS8lDfDt0k/SsTOTPDDP1BfW40RsxAmJKHitC
	 Y36onzlYBnlqRHFz/zXbhIPoYaqzMuoaaWluSE1SkzbS0yTHNnB7EYFApRITTccDMvEYW
	 GM4nZNFIlWfGDAsb0jMu0+I65NNqK6NeMO7SIug+eN1Ck1Do9C5J00f4jFCbbCWMrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
	b=x46654ulutro0dsKutLebz26R9tDy3RxpJrs0qpq70kzIhcg2UhyVHBACwWzhjQcdQLU
	 36OBQsJRGteCjF0enCz4onU4G3HIfm/ZmJRz97OasdsLABveNQJdaFwqPhKH2K5dlIdP6
	 KmxB54/gh1bnobRvJDJGv3GTL+8KqakEZXV7BbN4x8bBIMp9O3hK1JPfS+DeGfGam3E5C
	 PByVCpG1cLeC2bsvf08u2nNQOsLAPJnERu8dXGMfZEN+cp4Ikhx9pWgtC/zTgrXgI4fzn
	 AdZlPQF9TFAbHhQZkUrvrDknpcD5Y/C9e2rI+dOhVZkzlp8AQLIkKr5k0Une+hWY5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i7G/jYMs";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190C3606A33A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190C3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7G/jYMs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15016185e9.3
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912474; x=1797517274; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=i7G/jYMsKRdjeptGr3PwaRX0Gymgig+97tBnQE1f0K+vLzPLOPgQ1Yn4eMeGznYv6c
         4aEhN1bIKB6oDCyz0xwNz3ucQwe81gIEc9K0czVIiprAaOcwHOmQwTYYVaWTjOxaLrlg
         THjOKSvAkJ+9E7Sp89cy6OWcJeN1gpUAXym4cs84wNZd3h2AB7UsxvleRCSkz1beFRCn
         R36Xc4elPH8GipuQSjiBpB6lpi+7qcJTMBSkzGErUtfrBOCV+L9HpzFMgtL6G6kkEYS+
         USEVSX31/LSJXwnYJZaOOGQe35DbhFuZ6Wd29u4Y7CbEWbDjpsQGfFTyij0mvngRhkth
         /hAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912474; x=1797517274;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=zqC7x31a4rop5rILGocCP4CiJQ/cgLJ8F9XPfCYHQ72lXiu1ww/VEOpmRksqhnVoEd
         CBHeuXSHxIkR/snEhQkMXVbczj0Duk+hxFP0cXurgp1DPgrPSfKRrSstGegBWu/CWdv7
         jCTzS0BqT23h5YPJYOKK+LQE2WLxaLw/bii/CmW+jF8x71XiYSZGywDGNCVaewBCtZfl
         fCfQRZ7hFq2ILMwjl1YNAI4WlN3vLGphc9oFpCHf0vFYduVPqKIGSH4AiNv3he9DgF8k
         eQ+4AwDFJ+bEw8o5aUVZkIfaW7Lwgmunw0z0E60S5Ze2FCJd9DMTL89V+xFPsgpfJ2YV
         W4tA==
X-Forwarded-Encrypted: i=1; AL+hErGhiBN3Jfvomrw59PF6hriHWZNvzGwuQgRGQw1iha0zTfMHG7WXDAv74wn+MHpsxhuFnF3FsQfFow0mOS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z80oKMd28RDKfCHvl1rAVL2ei8GcVoyQxsaB5HreFnEvEyaUxvk
	zjsCSdolFGpLY7EB2bIJXpOdahmENCNOO4veKZDPR9TlmWxoMEnDghNu
X-Gm-Gg: AZFdTZcPfncVxkV/nMPq1Rhiz5GQK8WOvcD/xmcKpq6z7Pqh7AHseH6ALtowo4POZOF
	X+VJqh42gJHNGG8GYT/pHxExeYmXaDgPSKLkD2StcjvkgCYOvYPFQjXpAuHAU6N7r2MsjWUHuQN
	H62SA9tbTXE2HlG44XF8EO0VnqyypyvGPN0LRbGDjORIZPgzsLnH5EQ4m54Fi7NenZc+/7hDi8Q
	0kt5SCWKoxIpGywJrOdMzpyoHMEPdEZLn0QGTJ+OgioCfOHkpuyXZaC/JbawmZDkcmFRcD6GFqz
	fUPc5S+Q4GnjH3oIpamYeSjATz4+YPucf2OcEim1iZnMH9Y0SPTYeUnmVkrWyA93PvSB6oBx/dk
	NRSFfUv5kLmG7nG31LjiEvBKursyv96FXwF+OhUAlvOmJu8HrBeuPpi0rkY140Y/bbvgWkY5IFV
	VAzT6JaxDtweMDF5pr68GzPl4dca2VJ7fHmjJeIF6gvB4uokJkvXCPr2AYnCQjHf29GWppsk3+V
	KtpYKFGBoki2LtaoUyjthuhoHGaecRJ7cb6nb/ME6/G4rGz6lKzBhEOsHeVf1hRC+bm5q3AL5d7
	HANdC5bdcmxlQVrF0ZNoEwDzaAaGzrj5Ziy54i6poLqg4qvTkg1B7Z4cr014BU4zkKDMslo/oSH
	Z
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr118507315e9.34.1796912474351;
        Thu, 10 Dec 2026 06:21:14 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:13 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Subject: [PATCH v5 00/10] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:20:40 +0000
Message-Id: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADm1GmsC/13OTW7DIBAF4KtErEvEAMbQVe4RZcHPJKZy4gYcq
 1HkuxcnreqyfGi+93iQjCliJu+bB0k4xRyHSwnN24b4zl5OSGMomXDGFQDTtLN9H4O90zBmigq
 DsNw1PjBSyGfCY/x61u0Pr5xv7gP9uHT8XCS83srO+HfWxTwO6f78xATL6++e+b83AWWUawMgr
 dNg2t3pbGO/9cOZLEUTX2FQFeYL9oZLob3yUtVYrDBvKiwKbrwWAJ65lrkayxUWrMKyYO2CUHj
 UxrVyjed5/gblaaJFhgEAAA==
X-Change-ID: 20261108-halliday-dts-e6ed3a2b5cd0
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=5258;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=oez903krqDSPaiYhkPPcMd8CqD087Liqm9mrwLLmhn8=;
 b=NjZDnBwkjyyZsUtS5jXMHI12LZv5YQ6B0i+BnWhNgt++2Hi7sihDonkkCTXRyCGYpYT3peja9
 BX3j51FiAiuB9RSwhx6OE7Ob6rJ0PFLRsmEqyShJ0mpUKQ9ZJkPCyKX
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

This series introduces initial Devicetree support for the Qualcomm Halliday
(SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
(board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").

With this DT and the driver series, the headset boots to an initramfs
with a shell over USB NCM.

UFS, cpufreq and the thermal zones work too. PCIe with Wi-Fi and more
will follow.

The series is based on next-20261209, where all dependencies are already
present.

This work was made together with Claude, ChatGPT and Gemini.
Reviewed and tested on my Galaxy XR.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
Changes in v5:
- Rebase onto next-20261209, which has all the prerequisites
- Drop the tsens and SCM bindings, they are applied (Daniel, Bjorn)
- Rebase the ICE binding, it conflicted with the Glymur one in cryptodev
- Board: move model into the two .dts and add the revision to it
  (Konrad)
- Board: add Konrad's Reviewed-by
- Link to v4: https://patch.msgid.link/20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com

Changes in v4:
- Split the board DTS into halliday-samsung-xrvst2.dtsi and one .dts
  per revision, rev22 and rev25, and add their compatibles to the
  binding, as discussed with Konrad:
  https://lore.kernel.org/r/34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com
  Drop Krzysztof's Acked-by from the binding and Konrad's Reviewed-by
  from the board DTS, because both patches changed.
- Drop the rpmpd and UFS bindings, they are applied (Ulf, Martin)
- Add the Reviewed-by tags (Krzysztof, Konrad)
- Link to v3: https://patch.msgid.link/20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com

Changes in v3:
- Drop the TCSR binding, it is applied (Lee)
- Replace the qcom,ids.h and socinfo patches with one that adds the ID
  to include/linux/soc/qcom/socinfo.h, on top of "soc: qcom: socinfo:
  Drop DT bindings with IDs" (Krzysztof). Remove Konrad's Reviewed-by,
  because it was for a different patch.
- Rebase onto qcom/for-next, where that series applies
- The cpufreq series is applied and is no longer listed as a prerequisite
- Add the Reviewed-by and Acked-by tags (Krzysztof)
- Link to v2: https://patch.msgid.link/20261116-halliday-dts-v2-0-2c92438c6c46@gmail.com

Changes in v2:
- Order the patches by subsystem, with the SoC ones last (Krzysztof)
- Squash the "halliday" codename patch into the board binding
  (Krzysztof)
- Add the SoC ID patches, which were a separate series in v1
  (Krzysztof):
  https://patch.msgid.link/20261108-sxr2250p-socinfo-v1-0-06244862f5c6@gmail.com
- Move the OSM L3 binding to the interconnect series (Krzysztof) and
  the cpufreq-hw binding to the cpufreq series, so that each subsystem
  gets its patches in one series
- dtsi: Keep the Linaro copyright of sm8550.dtsi, which the layout
  comes from (Krzysztof)
- dtsi: Drop the empty chosen node (Krzysztof)
- dtsi: Sort the thermal trips by temperature (Krzysztof)
- dtsi: Put idle-states before domain-idle-states and
  arm,psci-suspend-param before the latencies, like glymur.dtsi
  (Konrad)
- dtsi: Use 0x0 for zeroes in reg, ranges, dma-ranges and
  redistributor-stride (Konrad)
- dtsi: Break the reg-names, interrupt-names, clocks and clock-names
  lists into one entry per line (Konrad)
- Cc Ulf Hansson for the rpmpd binding
- Link to v1: https://patch.msgid.link/20261109-halliday-dts-v1-0-289114ab8197@gmail.com

---
Stanislav Aleksandrov (10):
      dt-bindings: interrupt-controller: qcom,pdc: Document Halliday PDC
      dt-bindings: arm-smmu: Add Halliday SMMU
      dt-bindings: usb: qcom,snps-dwc3: Add Halliday
      dt-bindings: phy: qcom,usb-snps-femto-v2: Add Halliday HS PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add Halliday
      dt-bindings: crypto: qcom,inline-crypto-engine: Add Halliday
      dt-bindings: arm: qcom: Add Samsung Galaxy XR
      soc: qcom: socinfo: Add SXR2250P SoC ID
      arm64: dts: qcom: Add initial Halliday dtsi
      arm64: dts: qcom: Add Samsung Galaxy XR

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    7 +
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,usb-snps-femto-v2.yaml       |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |   13 +
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |   13 +
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     |  214 +++
 arch/arm64/boot/dts/qcom/halliday.dtsi             | 1871 ++++++++++++++++++++
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 15 files changed, 2136 insertions(+), 2 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261108-halliday-dts-e6ed3a2b5cd0

Best regards,
--  
Stanislav Aleksandrov <lightofmysoul@gmail.com>

