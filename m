Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247704;
	b=Z+pMkuaXPSqfUS8iMIOLbAlmZx5dI5ENQoXYKxfTgJemZUJ124sAN3vN8kNdNju6G3TJ
	 uZ3L/gnGBJSYfG+t/lAsgM/tSFbMDDjY7l9lUBiX5wzyLV/CczBVRMKDtgyS68aUHiN3B
	 1D/QSjuDNukDVN70mGvit5HhWEg/n+MpQuw8n+9L/q1/yVC54oWhgfrhnW+M+JiqOOp+T
	 rf1YRPp7YhrjBRiGNIBUnKC2QRZN6h8cugokshmjuzsyWuLXk7uu4XJ3h8/aXiY2IWPai
	 7NKOImpg4O8+/Hmv5XTlNgEee/KKi93LddZA8IwHvPF4nkD0A4uxbqhkgCTJ+f3TtWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hpW3GdGBeMUMJg2AQoHFiqM1sCl1Ozdx0d0hvlMY2kg=;
	b=3A6NoOTlFg5XYq8IsjBeB58Zg2DoS3S2QUDFayAQUd/hwtzboSRGqAbUZecydhzG5DaX
	 WTeSZxAK1aRtymlsdZAByHKhxVP/NtkWuOL3prBtFadX0xF2cJL0FEeCJhfK1BdtFRg/1
	 A8ynUaYDL4fE3uPrSwLtaIp5IJKsk1DYTU0chIBLsbirjjKN4F9nRnbptVHm72B2jk/I1
	 jaeDflMHTSWbK6/sYKU/GiHdX9PmRr3XFdkVXhstMBA4uILl+4daLTa9tKl/X0qWmz3qa
	 bb2Bjj07eg7ySPj3xLEAlRbwQE8MQomsRfOFycY2aIgVxgQzNHSoc3wILOJ5zWYHQWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnNKeV6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7E0606A685;
	Mon, 14 Dec 2026 11:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnNKeV6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760FF1F00936;
	Mon, 14 Dec 2026 11:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247704;
	bh=hpW3GdGBeMUMJg2AQoHFiqM1sCl1Ozdx0d0hvlMY2kg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mnNKeV6TcS8yJ5zpVSB1drMcHNB/yrrGgxikZXCrGN0D/JeSn0eVlC/WPzxMwmoN+
	 AcIRFtcEvfQ2yYA1CBVgueSJ8szMF1Ec4tEnolC+lt27WYUwLtI/qW4Wfijqc1o5qx
	 id77PSTKMifmxiC2oi2+3tZQkNbSoIK7mchPJsa4k9FZ1vsukGADz3XNa/H+hH+nVC
	 rHHMnlsXP/lEK0CrLM694m8alVfnEVFsy4sS+5BY6niHJB54eBjpaMaH2Zmvq6/TgE
	 ZzeX7ORsy7JB1b04ZUzicQ0G/Oio3Fk2YLsxn7ovMndGLi9PXzc1NmNZyE7/Bh7ZVJ
	 NOKcgUk5p81Ew==
Message-ID: <sashiko-outbox-268438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/22] arm64: dts: qcom: Add initial Camano dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-21-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-21-05cf157bf454@inferno0230.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:28:22 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] arm64: dts: qcom: camano: missing rpmhpd binding and driver
  support
- [High] arm64: dts: qcom: camano: missing tlmm binding and pinctrl
  driver
- [High] arm64: dts: qcom: camano: remoteproc_cdsp lacks driver match
  and binding
- [High] arm64: dts: qcom: camano: heterogeneous PMUs share PPI 5
  without partitions
- [Medium] arm64: dts: qcom: camano: remoteproc PAS nodes violate DT
  binding schemas
- [Medium] arm64: dts: qcom: camano: ufs_mem_hc compatible missing
  binding and driver
- [Low] arm64: dts: qcom: camano: usb_1_hsphy omits SoC-specific
  compatible
- [Low] arm64: dts: qcom: camano: CPU thermal zones place passive trips
  above critical
- [Low] arm64: dts: qcom: camano: usb_1 omits phys reference to on-SoC
  usb_1_hsphy
- [Low] arm64: dts: qcom: camano timer sets GICv2 CPU mask in GICv3 PPI
  flags
--

commit 6ae12c0b7438bd7ada3fb89b3f8e02a096c4b602
Author: Aditya Choudhury <mail@inferno0230.in>

arm64: dts: qcom: Add initial Camano dtsi

This commit adds the initial devicetree description for the Qualcomm
Camano SoC in arch/arm64/boot/dts/qcom/camano.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/camano.dtsi b/arch/arm64/boot/dts/q=
com/camano.dtsi
> new file mode 100644
> index 0000000000000..253adcd73bf29
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/camano.dtsi
> @@ -0,0 +1,3943 @@

[ ... ]

> +	pmu-a510 {
> +		compatible =3D "arm,cortex-a510-pmu";
> +		interrupts =3D <GIC_PPI 5 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +
> +	pmu-a715 {
> +		compatible =3D "arm,cortex-a715-pmu";
> +		interrupts =3D <GIC_PPI 5 IRQ_TYPE_LEVEL_LOW>;
> +	};

[Severity: High]
Should pmu-a510 and pmu-a715 use GICv3 PPI partitions to specify their
CPU affinities?

intc uses #interrupt-cells =3D <3> with no ppi-partitions subnode, so
gic_irq_get_fwspec_info() returns cpu_possible_mask for both PMUs.  Both
PMUs then claim all 8 CPUs, allowing armv8pmu_probe_pmu() to probe on
the wrong microarchitecture, and causing armpmu_request_irq() on the
second PMU to see PPI 5 already claimed and skip registering its handler
so Cortex-A715 overflow IRQs dispatch to pmu-a510.

Switch intc to #interrupt-cells =3D <4> with ppi-partitions for the A510
and A715 clusters and reference them in the fourth interrupt cell.

[ ... ]

> +		ufs_mem_hc: ufshc@1d84000 {
> +			compatible =3D "qcom,camano-ufshc", "qcom,ufshc",
> +				     "jedec,ufs-2.0";

[Severity: Medium]
Is qcom,camano-ufshc missing from
Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml and
ufs_qcom_of_match[]?

Without the binding entry, make dtbs_check fails.  At runtime, the host
controller falls back to generic qcom,ufshc with NULL drvdata instead of
setting no_phy_retention as qcom,milos-ufshc and qcom,sm8550-ufshc do,
which risks breaking UFS suspend/resume if Camano shares the same PHY
retention constraint.

[ ... ]

> +		remoteproc_adsp: remoteproc@3000000 {
> +			compatible =3D "qcom,camano-adsp-pas", "qcom,sm8550-adsp-pas";

[Severity: Medium]
Are the Camano PAS remoteproc compatibles missing from the DT bindings?

qcom,camano-adsp-pas is absent from
Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml (both
compatible and the 6-interrupt allOf branch).  Likewise, remoteproc_mpss
("qcom,camano-mpss-pas", "qcom,milos-mpss-pas") and remoteproc_wpss
("qcom,camano-wpss-pas", "qcom,milos-wpss-pas") are undocumented and
violate the single-string compatible enum in qcom,milos-pas.yaml, so
make dtbs_check fails for all three nodes.

[ ... ]

> +		usb_1_hsphy: phy@88e3000 {
> +			compatible =3D "qcom,sm8550-snps-eusb2-phy";

[Severity: Low]
Should usb_1_hsphy include a qcom,camano-snps-eusb2-phy compatible ahead
of qcom,sm8550-snps-eusb2-phy?

Every other non-SM8550 SoC in
Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml lists its
own SoC-specific compatible first so future Camano-specific PHY quirks
can be applied without breaking existing DTBs.

[ ... ]

> +		usb_1: usb@a600000 {
> +			compatible =3D "qcom,camano-dwc3", "qcom,snps-dwc3";
> +			reg =3D <0 0x0a600000 0 0xfc100>;

[Severity: Low]
Should usb_1 reference the on-SoC usb_1_hsphy via phys and phy-names
here?

Although camano-oneplus-benz.dts in this series provides them, any other
board enabling usb_1 without repeating phys =3D <&usb_1_hsphy> and
phy-names =3D "usb2-phy" will silently hit -ENODEV in dwc3_core_get_phy()
and dwc3_qcom_probe(), skipping eUSB2 PHY initialization and leaving
qcom->has_eusb2_phy false.

[ ... ]

> +		tlmm: pinctrl@f100000 {
> +			compatible =3D "qcom,camano-tlmm";
> +			reg =3D <0 0x0f100000 0 0x300000>;

[Severity: High]
Is qcom,camano-tlmm missing both a DT binding and a pinctrl driver?

No schema under Documentation/devicetree/bindings/pinctrl/ or driver
under drivers/pinctrl/qcom/ matches qcom,camano-tlmm, so make dtbs_check
fails and tlmm never probes.  Because the QUPv3 serial engines
(including uart5), sdhc_2, and board peripherals depend on &tlmm pinctrl
states and GPIOs, those consumers defer probe indefinitely.

[ ... ]

> +			rpmhpd: power-controller {
> +				compatible =3D "qcom,camano-rpmhpd";
> +				#power-domain-cells =3D <1>;
> +				operating-points-v2 =3D <&rpmhpd_opp_table>;

[Severity: High]
Is qcom,camano-rpmhpd missing from
Documentation/devicetree/bindings/power/qcom,rpmpd.yaml and
rpmhpd_match_table[]?

Without a binding entry or a match in drivers/pmdomain/qcom/rpmhpd.c,
make dtbs_check fails and rpmhpd never probes.  Since gcc depends on
power-domains =3D <&rpmhpd RPMHPD_CX>, GCC and downstream SoC peripherals
defer probe indefinitely.

[ ... ]

> +		remoteproc_cdsp: remoteproc@32300000 {
> +			compatible =3D "qcom,camano-cdsp-pas";
> +			reg =3D <0x0 0x32300000 0x0 0x10000>;

[Severity: High]
Does remoteproc_cdsp lack a DT binding and a matching entry in
qcom_pas_of_match[]?

qcom,camano-cdsp-pas has no fallback compatible, is undocumented in the
PAS bindings, and is absent from drivers/remoteproc/qcom_q6v5_pas.c, so
make dtbs_check fails and CDSP can never probe.  Its power-domain-names
("cx", "mxc") also match neither milos_cdsp_resource nor
sm8550_cdsp_resource, so dedicated qcom_pas_data and binding support are
needed.

[ ... ]

> +				cpu-critical {
> +					temperature =3D <110000>;
> +					hysteresis =3D <1000>;
> +					type =3D "critical";
> +				};
> +
> +				reset-mon-config {
> +					temperature =3D <115000>;
> +					hysteresis =3D <5000>;
> +					type =3D "passive";
> +				};
> +
> +				thermal-engine-config {
> +					temperature =3D <125000>;
> +					hysteresis =3D <1000>;
> +					type =3D "passive";
> +				};

[Severity: Low]
Are the 115 C and 125 C passive trips in the 12 CPU thermal zones
(cpu-0-0-thermal through cpu-1-7-thermal) unreachable above the 110 C
shutdown trip?

Once a CPU sensor reaches 110 C, the thermal framework initiates
shutdown, so reset-mon-config and thermal-engine-config can never be
reached.

[ ... ]

> +	timer {
> +		compatible =3D "arm,armv8-timer";
> +		interrupts =3D <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LO=
W)>,
> +			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
> +			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
> +			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>;
> +	};

[Severity: Low]
Should GIC_CPU_MASK_SIMPLE(8) be dropped from the timer PPI flags?

intc is an arm,gic-v3 controller, and per
Documentation/devicetree/bindings/interrupt-controller/arm,gic-v3.yaml
the third interrupt cell defines only trigger type bits[3:0] with no
GICv2 CPU mask in bits[15:8].  Although Linux masks out the upper bits
in gic_irq_domain_translate(), setting GIC_CPU_MASK_SIMPLE(8) violates
the GICv3 binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sm7550-soc=
-id-v1-v2-0-05cf157bf454@inferno0230.in?part=3D21
